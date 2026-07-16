on resourcePath(name)
	set me_path to POSIX path of (path to me)
	return quoted form of (me_path & "Contents/Resources/" & name)
end resourcePath

on run
	do shell script "open -a Terminal " & my resourcePath("console")
end run

on open location this_url
	do shell script "nohup /bin/bash " & my resourcePath("play") & " " & quoted form of this_url & " >/dev/null 2>&1 &"
end open location
