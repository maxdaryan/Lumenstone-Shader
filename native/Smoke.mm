#include "Core.h"
#include <cmath>
int main(int argc, char **argv) {
    @autoreleasepool {
        auto gpu = MTLCreateSystemDefaultDevice();
        NSLog(@"%@, %@ id=%llu RT=%d Apple9=%d unified=%d workingSet=%llu",
              NSProcessInfo.processInfo.operatingSystemVersionString, gpu.name, gpu.registryID,
              gpu.supportsRaytracing, [gpu supportsFamily:MTLGPUFamilyApple9],
              gpu.hasUnifiedMemory, (unsigned long long)gpu.recommendedMaxWorkingSetSize);
        if (argc != 2 || !gpu.supportsRaytracing) return 2;
        NSError *error = nil;
        auto lib = library(gpu, @(argv[1]), &error);
        if (!lib) { NSLog(@"%@",error); return 3; }
        auto pipeline = [gpu newComputePipelineStateWithFunction:[lib newFunctionWithName:@"knownTriangle"] error:&error];
        if (!pipeline) { NSLog(@"%@",error); return 4; }
        float points[] = {0,0,0, 1,0,0, 0,1,0};
        auto buf = [gpu newBufferWithBytes:points length:sizeof(points) options:MTLResourceStorageModeShared];
        auto desc = triangles(buf, 1, 12);
        auto sizes = [gpu accelerationStructureSizesWithDescriptor:desc];
        auto accel = [gpu newAccelerationStructureWithSize:sizes.accelerationStructureSize];
        auto scratch = [gpu newBufferWithLength:sizes.buildScratchBufferSize options:MTLResourceStorageModePrivate];
        auto out = [gpu newBufferWithLength:8 options:MTLResourceStorageModeShared];
        auto queue = [gpu newCommandQueue];
        if (!buf || !accel || !scratch || !out || !queue) return 5;
        auto cb = [queue commandBuffer];
        auto build = [cb accelerationStructureCommandEncoder];
        [build buildAccelerationStructure:accel descriptor:desc scratchBuffer:scratch scratchBufferOffset:0];
        [build endEncoding];
        auto enc = [cb computeCommandEncoder];
        [enc setComputePipelineState:pipeline];
        [enc setAccelerationStructure:accel atBufferIndex:0];
        [enc setBuffer:out offset:0 atIndex:1];
        [enc dispatchThreads:MTLSizeMake(2,1,1) threadsPerThreadgroup:MTLSizeMake(2,1,1)];
        [enc endEncoding];
        [cb commit];
        [cb waitUntilCompleted]; // Standalone smoke test only.
        if (cb.status != MTLCommandBufferStatusCompleted) { NSLog(@"%@",cb.error); return 6; }
        float *res = (float *)out.contents;
        printf("hit=%.5f miss=%.5f AS=%zu bytes\n",res[0],res[1],sizes.accelerationStructureSize);
        return (std::abs(res[0]-2) < 1e-5 && res[1] == -1) ? 0 : 7;
    }
}
