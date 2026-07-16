
// made my own lil launcher thing becauseeee why not :D

function run(argv) {
	ObjC.import('Cocoa');

	var logoPath = argv[0];

	function rect(x, y, w, h) {
		return { origin: { x: x, y: y }, size: { width: w, height: h } };
	}

	function tint(r, g, b, a) {
		return $.NSColor.colorWithCalibratedRedGreenBlueAlpha(r, g, b, a);
	}

	function plainLabel(frame, text, color, fontSize) {
		var field = $.NSTextField.alloc.initWithFrame(frame);
		field.setStringValue(text);
		field.setBezeled(false);
		field.setEditable(false);
		field.setSelectable(false);
		field.setDrawsBackground(false);
		field.setAlignment(2);
		field.setTextColor(color);
		field.setFont($.NSFont.systemFontOfSize(fontSize));
		return field;
	}

	var app = $.NSApplication.sharedApplication;
	app.setActivationPolicy(1);

	var W = 720;
	var H = 440;
	var cx = W / 2;
	var cy = H / 2;

	var screen = $.NSScreen.mainScreen.frame;
	var x = screen.origin.x + (screen.size.width - W) / 2;
	var y = screen.origin.y + (screen.size.height - H) / 2;

	var win = $.NSWindow.alloc.initWithContentRectStyleMaskBackingDefer(rect(x, y, W, H), 0, 2, false);
	win.setLevel(25);
	win.setOpaque(false);
	win.setBackgroundColor($.NSColor.clearColor);
	win.setHasShadow(true);

	var card = $.NSView.alloc.initWithFrame(rect(0, 0, W, H));
	card.setWantsLayer(true);
	card.layer.setBackgroundColor(tint(0.07, 0.07, 0.09, 1.0).CGColor);
	card.layer.setCornerRadius(18);
	card.layer.setMasksToBounds(true);
	win.setContentView(card);

	var logoSize = 170;
	var iv = $.NSImageView.alloc.initWithFrame(rect(cx - logoSize / 2, cy - logoSize / 2 + 42, logoSize, logoSize));
	iv.setImage($.NSImage.alloc.initWithContentsOfFile(logoPath));
	iv.setImageScaling(3);
	card.addSubview(iv);

	card.addSubview(plainLabel(rect(cx - 220, cy - 62, 440, 28), 'starting pekora…', tint(0.86, 0.80, 0.92, 1.0), 17));

	var spin = $.NSProgressIndicator.alloc.initWithFrame(rect(cx - 16, cy - 128, 32, 32));
	spin.setStyle(1);
	spin.setIndeterminate(true);
	card.addSubview(spin);
	spin.startAnimation($());

	win.makeKeyAndOrderFront($());
	app.activateIgnoringOtherApps(true);
	app.run;
}
