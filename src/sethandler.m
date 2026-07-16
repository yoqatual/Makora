#import <CoreServices/CoreServices.h>

int main(int argc, const char **argv) {
	if (argc < 3) {
		return 1;
	}
	CFStringRef scheme = CFStringCreateWithCString(NULL, argv[1], kCFStringEncodingUTF8);
	CFStringRef bundleId = CFStringCreateWithCString(NULL, argv[2], kCFStringEncodingUTF8);
	OSStatus status = LSSetDefaultHandlerForURLScheme(scheme, bundleId);
	CFRelease(scheme);
	CFRelease(bundleId);
	return status == noErr ? 0 : 2;
}
