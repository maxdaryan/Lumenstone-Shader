#include "Core.h"

// Build the machine-specific pipeline archive when the offline SDK is absent.
int main(int argc, char **argv) {
    @autoreleasepool {
        if(argc!=3) return 1;
        auto gpu=MTLCreateSystemDefaultDevice();
        NSError *err=nil;
        auto lib=library(gpu,@(argv[1]),&err);
        if(!lib){ NSLog(@"%@",err); return 2; }
        auto desc=[MTLBinaryArchiveDescriptor new];
        auto archive=[gpu newBinaryArchiveWithDescriptor:desc error:&err];
        for(NSString *name in lib.functionNames) {
            auto pipeline=[MTLComputePipelineDescriptor new];
            pipeline.computeFunction=[lib newFunctionWithName:name];
            if(![archive addComputePipelineFunctionsWithDescriptor:pipeline error:&err]) {
                NSLog(@"%@",err); return 3;
            }
        }
        desc.url=[NSURL fileURLWithPath:@(argv[2])];
        if(![archive serializeToURL:desc.url error:&err]) { NSLog(@"%@",err); return 4; }
        archive=[gpu newBinaryArchiveWithDescriptor:desc error:&err];
        for(NSString *name in lib.functionNames) {
            auto pipeline=[MTLComputePipelineDescriptor new];
            pipeline.computeFunction=[lib newFunctionWithName:name];
            pipeline.binaryArchives=@[archive];
            if(![gpu newComputePipelineStateWithDescriptor:pipeline options:MTLPipelineOptionFailOnBinaryArchiveMiss reflection:nil error:&err]) {
                NSLog(@"%@",err); return 5;
            }
            NSLog(@"Compiled archive hit: %@",name);
        }
    }
}
