Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854175;
	b=Qr3iKqdbrTr4pKuQICki5IPbaCMnVBJpYH9hMSqPWY3b440wxVRaleLfhMOnj6liVHOg
	 vCaYacayw8xYybwmaSkZgDmzcSFH87VslPcTQz6B8tKK0qIBOZlsEflrn9qHrFz11b2uV
	 8oXNvn5yT/QRIQF3a+trMYD9b0i4Lu6ZeHXzdOFQy5/2NtCXE2B+FScvF0z2YBIsCJ9ty
	 iX8N9mGOeqNz1hK0Q4RW7sKB7hCebML6X6zc+cGZKaK7A+FQdvYRApGtxUN3bRYE0KOTv
	 Qk/iSIr6Yk8p72XXIBXYVQ132yMl/FDpFok9hfwfFuzT7PPdOrtktIKwyKA9RFdfLFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854175;
	h=DMARC-Filter:Received:Date:From:To:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mgN+/Zp+H61JgZ8xe37peC8j3oJWGrWiaKIo2NucQQ0=;
	b=s5x/HF8rUNyp4Q8YRq7vl6y8KAtPKSLUChyQcy+lEsNSXWl2+t56i9L1N4O5wJUrsLot
	 14474Ux4L4u8c3VMeIPY9r6H2+E58Ggw/XDku67ySVYa+IdGnpUFbmi4w5nmIC/yzVc49
	 CKtyMqN0OJJwK9NSZfm/bPcS+7RA7Vx6wxxrF6VcwgKdKt0mFVtMMhNYlYwKv7wYhXS1l
	 rCMxLVDGiGThW3p5k6vAuXIcHxEFbPoVqWdIA+nyFAHZ8/RHZv4Wjjifd4kdSHuUjn6nU
	 ACDbmZy05Rhz60JffDcig7WRXiwHZL2/0E3oU7I1W+AY3CrQ8FYYkgWk4D8+1EAGsgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7F2CC606A31A;
	Wed,  9 Dec 2026 22:09:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F2CC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 37CFB2463C7;
	Wed,  9 Dec 2026 23:09:27 +0100 (CET)
Date: Wed, 9 Dec 2026 23:09:26 +0100
From: =?utf-8?B?SsO2cmcgUsO2ZGVs?= <joro@8bytes.org>
To: coconut-svsm@lists.linux.dev, linux-coco@lists.linux.dev
Subject: Re: SVSM Development Call December 9th, 2026
Message-ID: <axnRdcatq_uUS4dj@8bytes.org>
References: <axg8fviYbYcfDmM2@8bytes.org>
X-Mailing-List: coconut-svsm@lists.linux.dev
List-Id: <coconut-svsm.lists.linux.dev>
List-Post: <mailto:coconut-svsm@lists.linux.dev>
List-Help: <mailto:coconut-svsm+help@lists.linux.dev>
List-Subscribe: <mailto:coconut-svsm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:coconut-svsm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:coconut-svsm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axg8fviYbYcfDmM2@8bytes.org>

Meeting minutes are ready here:

	https://github.com/coconut-svsm/governance/pull/131

-Joerg
