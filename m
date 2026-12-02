Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238275;
	b=fPRqt+XEi6CngtThDfdbV1VGMAZtRwpAU6kYougU7E4AXi2bOhQWYmY/ll0kM+SxoOZr
	 x01BIvByyw+Ytq7wF88szDNuF6ke32t3zQk2pSZiobCWq9WDDFxLQW9+OE/zhygSuPdWJ
	 8jxR/fAArILoyY22XKovBiEnBh0J0WXH49ESDVGm5SO9rsjZU+36ZKbnx6IxzT2k3/fft
	 5RWtfdNFYWAGqun7AUstlWM6kShLx+6oX6YxI8nMy0Jgglx19bprpjB5kr1Ez43ee8sY/
	 LRSqHVKNbjpB7wNjgYtYeZBt0aMQo+TgG5pOfUIjjOPTdVyNrMfzKnwdsKiZv2ux3TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238275;
	h=DMARC-Filter:Received:Date:From:To:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QE1BxgW+081g5n7awJGkkWnX+G59uVOLHWDT5csBJxE=;
	b=1BqScPK+hrZ+nUsdZlEKy1iO80gOr/vrj11xvfpiZSObo/bTRotm39qaN0Bt6cbNi/qW
	 3kVZnL/OPnNRrImyrgA8WkQVlMYCQMmTKK6egyecAW+PS4MATPzGloS3nbxjkqPC784bg
	 u89N8fg2cf4aMUvVa6HWwfF8KBHpPUv7rW6UlcvIF9b+JmpBBoQrDT6QLO0UHQFa/PR3V
	 HUup3YkIbT/Cwhh6IzIOdUDKZPuCmmqIAWfv+SQOJLLK66y4bhCBy1sjTbsjYh8M350p2
	 oiGL9cIUkQ7cTIO4Yuie9S45GvZ/0hEMUMgfhVJ2mRw2s2wElBNoXdAjQijvr+Lg06Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3AAB5606A32C;
	Wed,  2 Dec 2026 19:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AAB5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 500CD2459C5;
	Wed,  2 Dec 2026 20:04:27 +0100 (CET)
Date: Wed, 2 Dec 2026 20:04:25 +0100
From: =?utf-8?B?SsO2cmcgUsO2ZGVs?= <joro@8bytes.org>
To: coconut-svsm@lists.linux.dev, linux-coco@lists.linux.dev
Subject: Re: SVSM Development Call December 2nd, 2026
Message-ID: <axBroccs6IBI8s1B@8bytes.org>
References: <aw79zcfFV1WktK7a@8bytes.org>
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
In-Reply-To: <aw79zcfFV1WktK7a@8bytes.org>

Minutes are now posted:

	https://github.com/coconut-svsm/governance/pull/130

-Joerg
