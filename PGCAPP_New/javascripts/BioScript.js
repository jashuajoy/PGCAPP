
function fnRegister() {
    var err, payload

    try // Exception handling
	{
        // Open device. [AUTO_DETECT]
        // You must open device before enrollment.
        DEVICE_FDP02 = 1;
        DEVICE_FDU02 = 2;
        DEVICE_FDU03 = 3;
        DEVICE_FDU04 = 4;
        DEVICE_AUTO_DETECT = 255;

        document.objSecuBSP.OpenDevice(DEVICE_AUTO_DETECT);
        err = document.objSecuBSP.ErrorCode; // Get error code

        if (err != 0)		// Device open failed
        {
            alert('Device open failed !');
            return false;
        }

        // Enroll user's fingerprint.
        format = objSecuBSP.FIRFormat.ANSI378;
        document.objSecuBSP.Enroll(payload);
        err = document.objSecuBSP.ErrorCode; // Get error code

        if (err != 0)		// Enroll failed
        {
            alert('Registration failed ! Error Number : [' + err + ']');
            return false;
        }
        else	// Enroll success
        {
            // Get text encoded FIR data from SecuBSP module.
            document.getElementById("hbio").value = document.objSecuBSP.FIRTextData;
            //alert('Bio-Registration success aaa !');
        }

        // Close device. [AUTO_DETECT]
        document.objSecuBSP.CloseDevice(DEVICE_AUTO_DETECT);

    }
    catch (e) {
        alert(e.message);
    }

    return;

}

function fnCapture() {
    var err

    try // Exception handling
	{
        // Open device. [AUTO_DETECT]
        // You must open device before capture.
        DEVICE_FDP02 = 1;
        DEVICE_FDU02 = 2;
        DEVICE_FDU03 = 3;
        DEVICE_FDU04 = 4;

        DEVICE_AUTO_DETECT = 255;

        document.objSecuBSP.OpenDevice(DEVICE_AUTO_DETECT);
        err = document.objSecuBSP.ErrorCode; // Get error code

        if (err != 0)		// Device open failed
        {
            alert('Device open failed !');
            return;
        }

        // Enroll user's fingerprint.
        format = objSecuBSP.FIRFormat.ANSI378;
        document.objSecuBSP.Capture();
        err = document.objSecuBSP.ErrorCode; // Get error code

        if (err != 0)		// Enroll failed
        {
            alert('Capture failed ! Error Number : [' + err + ']');
            return;
        }
        else	// Capture success
        {
            // Get text encoded FIR data from SecuBSP module.
            document.getElementById("hbio").value = document.objSecuBSP.FIRTextData;
            //   alert(document.objSecuBSP.FIRTextData);
            //  document.form1.TextBox2.value = document.objSecuBSP.FIRTextData;

            //alert('Capture success !');
        }

        // Close device. [AUTO_DETECT]
        document.objSecuBSP.CloseDevice(DEVICE_AUTO_DETECT);

    }
    catch (e) {
        alert(e.message);
    }

    return;
}

function DoubleEncryptpwd() {
    //for client side pwd encryption double hash with salt
    document.getElementById("pwd").value = CryptoJS.MD5(CryptoJS.MD5(document.getElementById("pwd").value) + document.getElementById("hr").value);
    return true;
}  

function fnCaptureWithEncrypt() {
    DoubleEncryptpwd();

    var err

    try // Exception handling
	{
        // Open device. [AUTO_DETECT]
        // You must open device before capture.
        DEVICE_FDP02 = 1;
        DEVICE_FDU02 = 2;
        DEVICE_FDU03 = 3;
        DEVICE_FDU04 = 4;

        DEVICE_AUTO_DETECT = 255;

        document.objSecuBSP.OpenDevice(DEVICE_AUTO_DETECT);
        err = document.objSecuBSP.ErrorCode; // Get error code

        if (err != 0)		// Device open failed
        {
            alert('Device open failed !');
            return;
        }

        // Enroll user's fingerprint.
        format = objSecuBSP.FIRFormat.ANSI378;
        document.objSecuBSP.Capture();
        err = document.objSecuBSP.ErrorCode; // Get error code

        if (err != 0)		// Enroll failed
        {
            alert('Capture failed ! Error Number : [' + err + ']');
            return;
        }
        else	// Capture success
        {
            // Get text encoded FIR data from SecuBSP module.
            document.getElementById("hbio").value = document.objSecuBSP.FIRTextData;
            //   alert(document.objSecuBSP.FIRTextData);
            //  document.form1.TextBox2.value = document.objSecuBSP.FIRTextData;

            //alert('Capture success !');
        }

        // Close device. [AUTO_DETECT]
        document.objSecuBSP.CloseDevice(DEVICE_AUTO_DETECT);

    }
    catch (e) {
        alert(e.message);
    }

    return;
}

function fnEncrypt() {
    DoubleEncryptpwd();
}
function fnVerify() {
    var err
    var str1 = document.bspmain.template1.value;
    var str2 = document.bspmain.template2.value;

    try // Exception handling
	{
        // Verify fingerprint.
        format = objSecuBSP.FIRFormat.ANSI378;
        document.objSecuBSP.VerifyMatch(str1, str2);
        err = document.objSecuBSP.ErrorCode;

        if (err != 0) {
            alert('Verification error ! Error Number : [' + err + ']');
        }
        else {
            if (document.objSecuBSP.IsMatched == 0)
                alert('Verification failed !');
            else
                alert('Verification success !');
        }
    }
    catch (e) {
        alert(e.message);
    }

    return;
}

