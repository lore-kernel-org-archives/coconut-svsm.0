Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.37.111.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795882955;
	b=Qj4ncO5MQaOIkD/G0ibs+KBxyn1C3kKZH4PpRs3bmvfYy5AxffqK7kVg24cOz3uTonUK
	 K9l7s/aKgxnE4G3ICVzukFOXxgVW4mRFq8wh/tBFcr2QHwK4Z1OE8Fx5ROlCW2FYaEC4S
	 1O80F+J3h2CdTbrOXIqe8jNQOxE091+dHoTKDtl0xcjFsxBwX3LkfGo09pgPl1aif+aUK
	 Awp9/dehrheMrsympOX+XNabnSR+crFK4ScrnY2op13lkJ0Pe4fiXgTl2zmt/puwfhsgn
	 wu773N51J+0ROdK6x1O3oQrlrqbTBHlCUhoAKvUrQvt+WetxjDODWVUVwf1cssfJt/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795882955;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=fevVcnOI5t23TDnL9d7fzXXzjY3e1M3T0X0NL6idBZ0=;
	b=N+yViHA/wT2YjL9jXQCFTaoEkCEDGjPDCpn4iOYENwrhd+TDBUvJFwrzwqWieRAuFkcU
	 qH+8DNwn/1TZa+GYBTAVkEh5EFFkevpcwePzTm+U5LG12SvFeXJ7ztocTo0aCJuwx9gx5
	 fpj0ldskapSKpuhW7TAyiHp61dc90Q/JjMrXmL5E6pIrSi5Lp1gI/mJWwSJg9j9Wl9yh4
	 /AgmJyA8ZFAUCpWpPtaMJETKG3fbyGxL6QpFUHlOa0av28vPRJOrgLp9pEAQhYAU7/Ijl
	 kn3c/bq6ZXjFj6leBJhqG69uturMLX48TrNBvgz8V1Vn+966I72G4aKyL8S2ZMEREQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=HansenPartnership.com;
	spf=pass smtp.mailfrom=HansenPartnership.com;
	dkim=pass header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=Ocz+IQ68;
	arc=none smtp.remote-ip=198.37.111.173
Received: from lamorak.hansenpartnership.com (lamorak.hansenpartnership.com [198.37.111.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92DE7606A321;
	Sat, 28 Nov 2026 16:22:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92DE7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=HansenPartnership.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=hansenpartnership.com header.i=@hansenpartnership.com header.a=rsa-sha256 header.s=20151216 header.b=Ocz+IQ68
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
	d=hansenpartnership.com; s=20151216; t=1795882953;
	bh=9kh3+vW/W8KvRJl/PRNuPRmbYX8wSyEMbNGH+lnOxW0=;
	h=Message-ID:Subject:From:To:Date:In-Reply-To:References:From;
	b=Ocz+IQ68Y4QxYHWRfYn4mzkW5VSxMcpdOr31/wUxc2c8TXffv+YKe9Yzq5TnrAWZU
	 TMfVY/McBGOOumX8R+FAk3WqFDIPMcnzcv1xLLH0dH4jJGY57jcRpcQ5YPI6esdobQ
	 PAlfN/3iRGqrmzR6MJ/5h2W8NHXYvr+c6RJzagiM=
Received: from lingrow.int.hansenpartnership.com (unknown [IPv6:2601:5c4:4300:d341::8309])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lamorak.hansenpartnership.com (Postfix) with ESMTPSA id 27A2B1C0345;
	Sat, 28 Nov 2026 11:22:33 -0500 (EST)
Message-ID: <48b525faef9940b75f4c49e80491417d6d40e8fb.camel@HansenPartnership.com>
Subject: Re: Discussion on policies around minimum rust version for
 coconut-svsm
From: James Bottomley <James.Bottomley@HansenPartnership.com>
To: Gerd Hoffmann <kraxel@redhat.com>
Cc: =?ISO-8859-1?Q?J=F6rg_R=F6del?= <joro@8bytes.org>, Mahmoud Nagy Adam
	 <madam@amd.com>, coconut-svsm@lists.linux.dev, linux-coco@lists.linux.dev
Date: Sat, 28 Nov 2026 11:22:32 -0500
In-Reply-To: <awmeo3YNfKSxVkSO@nucbdw.ghoffman.csb.home.kraxel.org>
References: 
	<d79ddac2ab65877504ace5a1fa2eab9cab3d5db3.camel@HansenPartnership.com>
	 <65vkyfqwo92zb.fsf@amd.com> <awglpsRXwJRS7aa5@8bytes.org>
	 <ef51cb7df408839ce80921d9133020c46da3c27a.camel@HansenPartnership.com>
	 <awkz05_7U4lmN17K@nucbdw.ghoffman.csb.home.kraxel.org>
	 <c84cba39a4bc68a20efca97b617cddf107761838.camel@HansenPartnership.com>
	 <awmeo3YNfKSxVkSO@nucbdw.ghoffman.csb.home.kraxel.org>
Autocrypt: addr=James.Bottomley@HansenPartnership.com;
 keydata=mQENBE58FlABCADPM714lRLxGmba4JFjkocqpj1/6/Cx+IXezcS22azZetzCXDpm2MfNE
 lecY3qkFjfnoffQiw5rrOO0/oRSATOh8+2fmJ6el7naRbDuh+i8lVESfdlkoqX57H5R8h/UTIp6gn
 1mpNlxjQv6QSZbl551zQ1nmkSVRbA5TbEp4br5GZeJ58esmYDCBwxuFTsSsdzbOBNthLcudWpJZHU
 RfMc0ew24By1nldL9F37AktNcCipKpC2U0NtGlJjYPNSVXrCd1izxKmO7te7BLP+7B4DNj1VRnaf8
 X9+VIApCi/l4Kdx+ZR3aLTqSuNsIMmXUJ3T8JRl+ag7kby/KBp+0OpotABEBAAG0N0phbWVzIEJvd
 HRvbWxleSA8SmFtZXMuQm90dG9tbGV5QEhhbnNlblBhcnRuZXJzaGlwLmNvbT6JAVgEEwEIAEICGw
 MGCwkIBwMCBhUIAgkKCwQWAgMBAh4BAheAAhkBFiEE1WBuc8i0YnG+rZrfgUrkfCFIVNYFAml2ZBI
 FCS3GUMIACgkQgUrkfCFIVNZKjQf/deRzlXZClKxTC/Ee2yEPqqS7mm/INUA49KdQQ5oIhSxkUBy0
 9J4qjMIo5F8ZFkFTqikBqeL35LKu7O7rn8WETfX8Bxvos3HUsl3jHo34DES4MUFIpoQPgtiLRGwLb
 K0cVCAArR2u2qj4ABmTRrs1I1kvdjEw6gatOuXtEe/j5O2fvfzTq9GBr0Q3n2IAsFXi4hLlx6VPE8
 tyWUZ8BWJKtih3JAeUiXFvASL3McV0rV9RnU0VbjEQEhSE7PMYhWpnDC9AyBb0lXJllQRvC3NSkUB
 8KVQgNNxRPss0WE/nBoZ4dFA42jTyzTz8lNylxZoAWV7WJb3QxVg4oCodRVrxxrQhSmFtZXMgQm90
 dG9tbGV5IDxqZWpiQGtlcm5lbC5vcmc+iQFVBBMBCAA/AhsDBgsJCAcDAgYVCAIJCgsEFgIDAQIeA
 QIXgBYhBNVgbnPItGJxvq2a34FK5HwhSFTWBQJgS5mYBQkbNYS9AAoJEIFK5HwhSFTWBpwIAL5Bk3
 5FB34U6iHmDzzgdCbxLTs43T/YQyJpcGIvopBvnI/fDY8oSG6Df64/O6B+1R+A8TDp6ZG5ysUWnCC
 6GuIaEHemBYkitMPglR6+sGCMQY7O0mlsPvdssvKK1KI9Bno4VU6ogaF2qVzefSqg1Djmf/DcsxWP
 rI/jdJ8FB5AYR2rjIdDFc+zRdAJuavo1/anyY2wgpFh/3R8IOYAEfWV9nGgYkf9+tA4EIn1sxE0I3
 L5oW2N3mbyRrkzuBwO8ztMCwqEPk7moWzhokcZqMXiAIahaZdkashJC+s2X2RZSGCy+g+pvY5NN4B
 BVG5XwLgVBqbHMTcxE0fbmPqz+q6O0LEphbWVzIEJvdHRvbWxleSA8amVqYkBoYW5zZW5wYXJ0bmV
 yc2hpcC5jb20+iQFXBBMBCABBFiEE1WBuc8i0YnG+rZrfgUrkfCFIVNYFAmODZ5ACGwMFCRs1hL0F
 CwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgkQgUrkfCFIVNZu0Af/TzvL2/NdgAcw9uN3x60H8
 jc4QUq14VpxcFEFEMpcj1morkX/G93V+56HBBaXZj+yK8PhxIA/SIz+sU7C/0YvKuvzakP8ZX/7WJ
 e32SOUtjfr/VTaqjIBzNj6OxLvZpmNbBw7s6DwhhNpHOWqJ/1ml+PtDRDV71IB58yVqQjp1xlNKVl
 ZppcJ5908EJzsFnRIVjiQiDSKoppqB2BCibBbrWcln7CiWMyOC/cco6SIn6twH+f7+aivJ3xGcOE2
 a9gBKF5rNi9TBoX9oyPmshv/TDmnohsVrH7AYXlGYfZTk15SWEiROh1QX8/uD9wl/gcIv5EDUpT/F
 L2jzOsA5663bw==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2 
X-Mailing-List: coconut-svsm@lists.linux.dev
List-Id: <coconut-svsm.lists.linux.dev>
List-Post: <mailto:coconut-svsm@lists.linux.dev>
List-Help: <mailto:coconut-svsm+help@lists.linux.dev>
List-Subscribe: <mailto:coconut-svsm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:coconut-svsm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:coconut-svsm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-11-27 at 16:37 +0100, Gerd Hoffmann wrote:
> =C2=A0 Hi,
>=20
> > Would I be right in guessing it's just Cstr16 and the variable
> > interface you get from them?
>=20
> Yes, for the most part it is support for those uefi strings.
> Also Errors and Status codes.

So you can get the strings and errors from

https://crates.io/crates/r-efi

And widestring has a no_std version as well for Cstr16

https://crates.io/crates/widestring

Both of which seem to have much more conservative rust version
requirements than even coconut is proposing.  I think that's because
both the above aim to be shippable by distros and uefi-rs doesn't seem
to have any ambitions in that direction.  However, debian is trying to
package it in testing, where the rust version is 1.97.1 and which
should become stable some time in mid 2027; when that happens debian
will actually be committed to uefi-rs bug fix backports even if the
uefi-rs project goes beyond them in rust versions so we could rely on
the debian stable branch to keep everything conservative if we can wait
until Forky becomes stable?

> The variable interface is actually internal, but it needs
> parse uefi strings ...

If the above works, I think that would solve the problem long term and
coconut could actually stick with 1.88

Of course, what this proves is that unless the direct and indirect
dependencies are vetted for also following conservative rust version
policies, coconut is going to get forced by them regardless of what its
own policy is.  So what actual policy coconut follows is up to you.

Regards,

James
