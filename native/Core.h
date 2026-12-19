#pragma once
#import <Foundation/Foundation.h>
#import <Metal/Metal.h>

static id<MTLLibrary> library(id<MTLDevice> gpu, NSString *path, NSError **error) {
    if ([path.pathExtension isEqual:@"metallib"])
        return [gpu newLibraryWithURL:[NSURL fileURLWithPath:path] error:error];
    NSString *src = [NSString stringWithContentsOfFile:path encoding:NSUTF8StringEncoding error:error];
    return src ? [gpu newLibraryWithSource:src options:nil error:error] : nil;
}

static MTLPrimitiveAccelerationStructureDescriptor *triangles(id<MTLBuffer> buffer, int count, NSUInteger stride) {
    auto geom = [MTLAccelerationStructureTriangleGeometryDescriptor descriptor];
    geom.vertexBuffer = buffer;
    geom.vertexStride = stride;
    geom.vertexFormat = MTLAttributeFormatFloat3;
    geom.triangleCount = count;
    geom.opaque = YES;
    auto desc = [MTLPrimitiveAccelerationStructureDescriptor descriptor];
    desc.geometryDescriptors = @[geom];
    return desc;
}
