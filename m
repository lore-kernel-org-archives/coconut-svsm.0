Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.214.250.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739269;
	b=FQ7PYLBSpqEGl8oKFA/7ipY3E1iUIcug4hI4A6p26SC5H9JgfVmnL2EatdCYg5NXwkND
	 He85i5Sh6VqtJa81N57V+gsyPRXW7SggRVNsxScLxM3W+q1aNjvTunCSyKZyiJFJ2YnJI
	 LV7M0Lb5UPWmcTFOsfgXhhKGTLoNPaZ0wBZXkC9+uMASMS/G5SegKHEs3uoH6j6b0Yz2b
	 VVuXZAk9H7s01POUqdYnUHey6rL9hKmE78TP2xYV2ozBUr2WArH2YKcg1XBW65k9FEDyj
	 g34KygMp1mJI2WWw4pmVPDhxEZa6eScDeBGfF39TLNC+JpjcLbITgjmgHsuy3wWl1CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739269;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=4Zs/P8XXBrbIsoR8/vFR7ipWXPV+kWo5xK0roj6bm7g=;
	b=WasENeL09mNQpjsudYjINw2LOcJqGOPA+zKo6nib3LKFqMU84RONY0IqWTgyRLWKYBFf
	 +FJfw46TZZ+LCedaSaEm3SpsFkB0hLq0AdUgFsL91PzO22fkPsYCBqkYFYMZrsMXxxT+U
	 dflG7pbEQmXVMcYYkmSQCUTKOIPK/ue0aoavFFHbIxxep1fhYYCMt0tm8ZT6AiqAotgkX
	 W22N1GGooBHgVFRNfgDxCpdrrQj6sTdiIw5/PW2RERm/ThwK2DV0MUOBNAdZrgJcNE+D6
	 1vgUEt3aGJZzVXVu8ClVTH1zDJ3Y2vHPoO5k8Jksm+OzqObQ7mVqhJNqnwfKa2lml3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=8bytes.org;
	spf=pass smtp.mailfrom=8bytes.org;
	arc=none smtp.remote-ip=85.214.250.239
Received: from mail.8bytes.org (mail.8bytes.org [85.214.250.239])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B6387606A686
	for <coconut-svsm@lists.linux.dev>; Tue,  8 Dec 2026 14:14:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6387606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=8bytes.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8bytes.org
Received: from 8bytes.org (p549216fa.dip0.t-ipconnect.de [84.146.22.250])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.8bytes.org (Postfix) with ESMTPSA id 30123244ACE;
	Tue,  8 Dec 2026 15:14:27 +0100 (CET)
Date: Tue, 8 Dec 2026 15:14:26 +0100
From: =?utf-8?B?SsO2cmcgUsO2ZGVs?= <joro@8bytes.org>
To: Paolo Bonzini <pbonzini@redhat.com>, 
	Sean Christopherson <seanjc@google.com>
Cc: Michael Roth <michael.roth@amd.com>, 
	Liam Merwick <liam.merwick@oracle.com>, Vishal Annapurve <vannapurve@google.com>, 
	Ninad Naik <ninadnaik07@gmail.com>, Joerg Roedel <joerg.roedel@amd.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, James Bottomley <James.Bottomley@hansenpartnership.com>, 
	kvm@vger.kernel.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, coconut-svsm@lists.linux.dev
Subject: Re: [PATCH v5 7/7] KVM: selftests: Test the SNP APIC-ID-list GHCB
 request
Message-ID: <axgQdZX9d_TedhUZ@8bytes.org>
References: <20261208140420.2517613-1-joro@8bytes.org>
 <20261208140420.2517613-8-joro@8bytes.org>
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
In-Reply-To: <20261208140420.2517613-8-joro@8bytes.org>

On Tue, Dec 08, 2026 at 03:04:20PM +0100, Jörg Rödel wrote:
> From: Joerg Roedel <joerg.roedel@amd.com>
> 
> Check feature discovery through both GHCB interfaces and verify that
> legacy SNP guests cannot invoke the event. Measure the BSP VMSA and
> associate it after launch finish succeeds, as required by the SNP
> vCPU state ABI.
> 
> Create vCPUs with sparse APIC IDs and check every descriptor entry and
> the bytes beyond the descriptor. Verify that zero-page queries and
> one-page requests at the 1024-vCPU boundary report the required size
> without writing. Cover missing RAX and invalid buffers. Request eight
> pages from a buffer with only one page mapped to verify that the request
> succeeds when the descriptor fits and fails without writing when the
> descriptor needs a second page.
> 
> Use GHCB protocol version 2 and a VMGEXIT memory clobber so the
> compiler preserves access to the shared request and response. Use the
> standard test-data allocator to keep GFN 0 out of the private launch
> ranges, and pass the vCPU count as u64 to match vcpu_args_set().
> 
> Sashiko flagged the variadic type mismatch. Codex assisted with the
> ABI review, test coverage and build verification. The test built with
> GCC and Clang. Runtime testing requires an SNP host with /dev/kvm.
> 
> Signed-off-by: Joerg Roedel <joerg.roedel@amd.com>

Actually this one also got:

Tested-by: Liam Merwick <liam.merwick@oracle.com>
Reviewed-by: Liam Merwick <liam.merwick@oracle.com>

on v4, not sure where this got lost... Sorry about that.

-Joerg
