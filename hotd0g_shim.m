python3 -c 'open("hotd0g_shim.m","w").write("""#import <Foundation/Foundation.h>
#import <objc/runtime.h>

static NSXPCConnection *gConn = nil;

int hd_connect(void) {
    @autoreleasepool {
        if (gConn) return 1;
        gConn = [[NSXPCConnection alloc] initWithMachServiceName:@\\"com.apple.siri.VoiceShortcuts.xpc\\" options:0];
        if (!gConn) return 0;
        Protocol *proto = objc_getProtocol(\\"VCVoiceShortcutManagerXPCInterface\\");
        if (proto) {
            NSXPCInterface *iface = [NSXPCInterface interfaceWithProtocol:proto];
            gConn.remoteObjectInterface = iface;
        }
        [gConn resume];
        return 1;
    }
}

int hd_has_proxy(void) {
    @autoreleasepool {
        if (!gConn) return 0;
        id proxy = [gConn remoteObjectProxy];
        return proxy ? 1 : 0;
    }
}
""")'
