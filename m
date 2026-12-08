Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750517;
	b=mZQQlhL2HtMsWHrifhjCAJZ190N3KgEbekF/vQi2/gg51FesYH4OdGb1ntYYFT/rfYgN
	 5l1bpXNBkydxU3T2wbVq80FbBh/WxV/TNSrk7Xh1qieOXxZ/D/nes3VXaM1mRf6ho0bNu
	 n6DdJfgJ8GPtchcaG5TmdxDN0FFykZNPAWTRlMrhGlEvTsDbm9Juf5+xlHE3lQJ9v92Ea
	 j4jDknlRXUQq2mc3JS4TnOeS+24f4LZt0+YDGA4aWTEneS0ey6x4qDH5cH46taGIINm5e
	 2WsyNMAITI3B9RIwY5K+riy+zCICeOVnSmdzpd5pyzfcoojyzENAW6qp2a144EDKo3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750517;
	h=DMARC-Filter:Received:Date:From:To:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding;
	bh=95cPTHEGwv+Xno6d3ItO8QczAds8l9G1esjEmd6Hvi4=;
	b=y2wgeGSCM3lwT1joaedX0PKw10I1BdcA4FwE0gV1nkT5Rf37Aml38RpfMn5PcgNnPdpi
	 MKd5Gq8EwBatAQZIAQuqKsncpmgca46hoJmIIQAshGWYw8V5Zsmy9HA4cIdq5179nFnl3
	 6V8p1oPp7gJ7+jrAlA7cPER+cFZGKXLlG5u8gka3KgYbiZoWuoMQ6d8jhy3eFKxd7170/
	 YcHNy0u9oIg0qHcxgLdXYHkUP4Vb+B54303WT47ZlDkaB7eEDeLz5XFixMJ8+DKohzbih
	 HznnOVFJvOv22wsb/KYRUmqgQJ1/wp1eMSWWoKehUlWfSyHCRZdmPDI1NmfOwIS/ILg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 32C09606A68C;
	Tue,  8 Dec 2026 17:21:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32C09606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 7BA5324626A;
	Tue,  8 Dec 2026 18:21:55 +0100 (CET)
Date: Tue, 8 Dec 2026 18:21:54 +0100
From: =?utf-8?B?SsO2cmcgUsO2ZGVs?= <joro@8bytes.org>
To: coconut-svsm@lists.linux.dev, linux-coco@lists.linux.dev
Subject: SVSM Development Call December 9th, 2026
Message-ID: <axg8fviYbYcfDmM2@8bytes.org>
X-Mailing-List: coconut-svsm@lists.linux.dev
List-Id: <coconut-svsm.lists.linux.dev>
List-Post: <mailto:coconut-svsm@lists.linux.dev>
List-Help: <mailto:coconut-svsm+help@lists.linux.dev>
List-Subscribe: <mailto:coconut-svsm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:coconut-svsm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:coconut-svsm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

Hi,

Here is the call for agenda items for this weeks SVSM development call.  Please
send any agenda items you have in mind as a reply to this email or raise them
in the meeting.

Currently on the agenda:

	- Continue discussing the TPM strategy

We will use the LF Zoom instance. Details of the meeting  can be found in our
governance repository at:

	https://github.com/coconut-svsm/governance

The link to the COCONUT-SVSM calendar is:

	https://zoom-lfx.platform.linuxfoundation.org/meetings/coconut-svsm?view=week

The meeting will be recorded and the recording eventually published.

Regards,

	Jörg
