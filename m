Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144782;
	b=MlY4JUlbo1uQYIChPQV+1GrHIq93uppw1vbS/HeWHTa+kg3IPen/CiAVBTx+h7c3z7o+
	 CE2K62gsynWl9Vvy35D2Fk6dJe5Fuc+DwlNNQwcIi66T/gYkogz54d5tyQvRfrf8sQMNH
	 TSb9IEvfjJ3W1jJnpeBPqMdKsXj3EEzQJLz++EoSa/cGLBz7m3bEfB4Cwl76sCZArG6zy
	 K1cyhsKcFBfDraN/JTabpFg/Vpq341TNSkLdaanmKCCH5SJmNn+8GGPjlcxrNyBrsLLL0
	 K98gGHO7OqiR+tHUdBN9/Xi9+MKzflBIonXD/odgPkuwC5gE+Z5G6dxI3iao758zNrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144782;
	h=DMARC-Filter:Received:Date:From:To:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding;
	bh=xDbalgzEAw/WnFSbBGkgGjKeJW+sRal2no/fT1tGXpI=;
	b=kQxcY4SFcmkLIJg9mwxHQ+H87zVdhV1629k8LpMStE6Su+Bis5NMc1RnD/tLESLNyEG4
	 8PwdGgUjw7HZXwub2xWbymNSqNT5SqOTUB139zyW7vxG1SA9ZstTsxdsaEkvlDJg0UgRc
	 MN4KOQ97UVGpVyoKUIDnfFtSVdIj0fuSXVUuRknijn3KYyT39t9OG+64LSsyl7VA4jLx/
	 TS2xCk6KUW6sK0Ix/famMU9Fcv6Pa/CW8wPQf1SQgUy4gXmpKeq+cE46t5D2KtLrWTIVk
	 XCSAQpkKMxUEedi9k8nJisNyOs2g15gXMZsnYLyeFBiitpYlEh3XcIAyYQcZspnE89A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9B5AF606A31A;
	Tue,  1 Dec 2026 17:06:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B5AF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 35DAA2453C1;
	Tue,  1 Dec 2026 18:06:20 +0100 (CET)
Date: Tue, 1 Dec 2026 18:06:19 +0100
From: =?utf-8?B?SsO2cmcgUsO2ZGVs?= <joro@8bytes.org>
To: coconut-svsm@lists.linux.dev, linux-coco@lists.linux.dev
Subject: SVSM Development Call December 2nd, 2026
Message-ID: <aw79zcfFV1WktK7a@8bytes.org>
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

	- Discussion with SVSM downstream consumers (Linux distros, CSPs, ...,
	  ?) and the community about requirements around Rust compiler
	  updates.

	- New GitHub PR state handling proposal involving the Draft PR state.

	- Handling of TCG TPM security fixes.

We will use the LF Zoom instance. Details of the meeting  can be found in our
governance repository at:

	https://github.com/coconut-svsm/governance

The link to the COCONUT-SVSM calendar is:

	https://zoom-lfx.platform.linuxfoundation.org/meetings/coconut-svsm?view=week

The meeting will be recorded and the recording eventually published.

Regards,

	Jörg
