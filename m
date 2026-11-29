Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795970409;
	b=vgtoKsrCH0ljwVbIb5Vmgft1eVXyA+dOD6fSQRdPoxV/h+P3nO6HZlOtZDXAObBdypdA
	 OKY9o2d4M+D+uNQubj5n2fbHg4n6cticeoDJnqx1CGtOVBVJEQrml7o0ppoAHuM+mSU9G
	 aCNRuYNp9qyxqvlgDltTa+17LhcB0xvpH7E7FmtcUROo0H3thchwah3FCu6QUUvWawuHN
	 FR3Z0FtUgIJr0Fu1hJmT4J3DaZG4SzTzaoKRxwzeKcg4Dfr9UQOdHFYTAoAi8Lao4Mtny
	 UpkWOG7lxyWCR8+LEAijvNcncAgsyNRFEbNF6cXqqkwHArU89VWvYvvTBUZKreVci3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795970409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3K5b3RiKjmie0x7HpU4UpqB/O7CyY/0daDyWYAg+uzk=;
	b=bN533ZsvBfCLmN5EzK79De54rDX2CRg3MPbvbmUM0mp46EHHc1ruWZ6RFahXcbmir9Cv
	 S2UThWqoOLwsHP/sB1mfdlKGwaCajX+7a8Gd4QDfuxowugkGHLoXCNY2JFYMMG1psRc5M
	 1GnTr9j4/6Tb4pEwKhOMdU3P6Rhum6TaaEsevqnoXwxeQSuvkmb3DXUqxu4nqyjxEiqzj
	 lV3pgNq0hdFH1Ckn62842BUc7jOec09XLeW6kd/jLoUd1pew7Pz+N6wfCyJi7jA9jY/T5
	 HvXP7pOkZlSJEb3pMZ397oR65/FgtNJ04pAzAfUeTM5kC87Yw29q4f+HnIOP7Hiy1Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vFJk1zDD;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95BF2606A32A
	for <coconut-svsm@lists.linux.dev>; Sun, 29 Nov 2026 16:40:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95BF2606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vFJk1zDD
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38699cf08dfso12831445eec.1
        for <coconut-svsm@lists.linux.dev>; Sun, 29 Nov 2026 08:40:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795970409; x=1796575209; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3K5b3RiKjmie0x7HpU4UpqB/O7CyY/0daDyWYAg+uzk=;
        b=vFJk1zDDrBAUkJSSxJPTxucIq0YLiqSV/lXsr6JfQZ54tC4FTO1PcHFB0uTB6PrEXO
         8pnvM/RjNpV9V1yDY/GgUBYQa4Voo7dGN+2t/548DaIQKOLIfHcF0YONnYyEiMcCtHab
         qPyhUt4d7zr2RO1CujiDnPHjrgWbsHuNL2k6RMoB8iQ6rQFjKpUQx34xL8HVStP7lcBW
         OW4AF5Ms+VBpHLGkK1EBUEzn80rZEdQvUZgDUu+GNTOnq+3dDFpfJxFavgCKgUagV08R
         G7+yamXYdxgjvR+1onmyNr/8vcJBr7ge2s2O1guz7hdz6NmfQi7nJw5CFWC6U34lsiH9
         +BFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795970409; x=1796575209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3K5b3RiKjmie0x7HpU4UpqB/O7CyY/0daDyWYAg+uzk=;
        b=aqPpJSxtv30BFX9HC9GBgMZd62Gc9rBa6PA1NM67ptp4FALQXrmzFbmmTig1UIbcPl
         SO19YMNTXfSUBj6AE/23v4SCeP7yzLUvie7iWUeI0HOXcdW8bN2f3L7CUGTOUq/1Xakv
         G43thbzveVIzytWyeyMf7oxUbqZStX3rgpqREiHj8hktJBBlywUkjQFxyq/HOTVnMrUt
         t3wT6SfKlnE7+JyAdk7Um+2jVBRBGxk56K7kTaN4MdEuQWTsUVmSzzZHnZ/oiaXjvLZ9
         qNMIAXRbzcMxzL8wTt/YeRTAj0+jjXdFgxnCEPo7YyBiwrxF3S8hCozmAvG89o4zPxiJ
         TKmw==
X-Forwarded-Encrypted: i=1; AL+hErHuD9X+SLzFpD3GzmNoGoAXTN87KAj19pTT8BdsXOQc3VdpN/89qjgTFoIcfFc91txOsrUJpgHwNGnO4vs=@lists.linux.dev
X-Gm-Message-State: APuU4Z+ABcxaH5z07/4K7PvGTlZSzhYq/mXzYvN8vJpfJCTs+Q/86ZMf
	1HmzX65q4X4A1UWaUjy72zaGvyZG+cfw1CLHtTSayGaUhjhZ2olHVf7C
X-Gm-Gg: AZFdTZfKa3lAhzbDxCuLs/eaTt2Yokx3L8nrUAVC8mf2MX+VZFaelWdlOZhf5IUzUNK
	ZgxEnE62udjiihPhrK3gUeg3bCWPbTMR1NzQlIVeZ7MrdfseD4UWawkcmZye06weFrPOfuRLfb+
	3nbbCScE/UL541nLhenQGfoTkOu0roCqitkQW7rZbz+mqUhYvooX/R0I4ZXLwD/Fum/PNJcA0th
	Y8Qx6JiAqiJ9c1UgoGVJVwOQYpkt2KGs61LECyQ6S/IbuMfqrqUZukDeEoM0G6ZINNCd5rVU35y
	AkVH0Qjy7xjAcCqSw94cJQOK3Oo46XgMahYlb5M8jsuyowdj1HmjnNoSqZ3VdlYAj8JpDTAUVKR
	T1KBQT4JxHMsGqo5/PrlbEz00MydigSy7hzI07kei/VjQviI+wrTf9VLpnmKLjPs2cGKt5cC7J0
	f22IkjiP5KbydspllMeeEpkNtaOt3GTdSQnDVV4qwSGiwgz8+ZjTU6tx13cLGJPUTbwesk7yCBX
	M2oWzjJpVVpSWPmf7JwKTdmzC/KmzVpKaRzXAzMhpE0/FD80UpDmc5sChISPiNoVXIp3GLRbwz/
	0mC5KLjFd5iasdAANYOzkfIvR5ibjKZDc+6XxldQY/hVL7G6kwY7iTnSmWt24W8h/utO57yqblG
	MMP3riEsR7G2B6xQo
X-Received: by 2002:a05:7300:1909:b0:383:f646:9feb with SMTP id 5a478bee46e88-3856c4b8304mr45182748eec.2.1795970408517;
        Sun, 29 Nov 2026 08:40:08 -0800 (PST)
Received: from dev ([223.181.113.251])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm51901718eec.17.2026.11.29.08.39.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 08:40:07 -0800 (PST)
From: Tanish Desai <tanishdesai37@gmail.com>
To: dwmw2@infradead.org
Cc: joro@8bytes.org,
	pbonzini@redhat.com,
	seanjc@google.com,
	thomas.lendacky@amd.com,
	ashish.kalra@amd.com,
	michael.roth@amd.com,
	nsaenz@amazon.com,
	anelkz@amazon.de,
	James.Bottomley@HansenPartnership.com,
	huibo.wang@amd.com,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	kvmarm@lists.linux.dev,
	loongarch@lists.linux.dev,
	linux-mips@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	kvm-riscv@lists.infradead.org,
	x86@kernel.org,
	coconut-svsm@lists.linux.dev,
	joerg.roedel@amd.com,
	hmushi@amazon.co.uk,
	snambakam@linux.microsoft.com,
	dwmw@amazon.co.uk
Subject: Re: [PATCH 17/16] Documentation: kvm: Renumber KVM_CREATE_PLANE and restore the kvm_run label
Date: Sun, 29 Nov 2026 22:09:55 +0530
Message-ID: <20261129163955.17613-1-tanishdesai37@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261113002948.53522-1-dwmw2@infradead.org>
References: <20261113002948.53522-1-dwmw2@infradead.org>
X-Mailing-List: coconut-svsm@lists.linux.dev
List-Id: <coconut-svsm.lists.linux.dev>
List-Post: <mailto:coconut-svsm@lists.linux.dev>
List-Help: <mailto:coconut-svsm+help@lists.linux.dev>
List-Subscribe: <mailto:coconut-svsm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:coconut-svsm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:coconut-svsm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

David Woodhouse wrote:
> -.. _kvm_run:
> -
>  .. _KVM_CREATE_PLANE:
>  
> -4.145 KVM_CREATE_PLANE
> +4.147 KVM_CREATE_PLANE
>  ----------------------
[...]
> +.. _kvm_run:
> +
>  5. The kvm_run structure
>  ========================

I hit the same kvm_run label problem while reviewing patch 08:
with the original placement, the :ref:`kvm_run` in the
KVM_CAP_SYNC_REGS section rendered as "4.145 KVM_CREATE_PLANE".
Moving the label back above section 5 fixes it in an htmldocs
build, and 4.147 is the next free number after
4.146 KVM_SET_MEMORY_ATTRIBUTES2 in current mainline.

Reviewed-by: Tanish Desai <tanishdesai37@gmail.com>
