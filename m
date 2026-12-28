Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17338606A31F
	for <linux-snps-arc@archiver.kernel.org>; Mon, 28 Dec 2026 19:39:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wPeunnk/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RVtl1Usd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jw5ajRlJIIL8mrIPjRytA1mz745LNlsuuE14zCEF0lI=; b=wPeunnk/sGF3uXrPfBaT2wf1Y8
	KePnSGLhcct+hQdRoh20cmwzdX/1rN8BX+Juw4fPGmygBrWjlvDNL0kTgz4pblF75dq6s3L22URqM
	8nRUNz5sL2fpuE9IsVvFKyCowCOTgcn8yVBNFZOSioECbO27/99AOVlvwg8o5aByhZVGdYCIQwuJq
	FKJRDgWz9bWZHV3C66J5HgiKz7IkPd9+8X4w11O+xlz4S0SeQkvJFxo8/cLbVkCeu+npLQoLgfH/0
	I+aNqWEAUTJINGHkppNAmNB439EFvzQt2Fwe0y78ajZnFhb1/mDmKayA5zYV6ot1e4vrUAvm+y2T2
	WuQvQv/A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiGZC-00000002n89-2mng;
	Mon, 28 Dec 2026 19:39:34 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiGZB-00000002n7l-18zD
	for linux-snps-arc@lists.infradead.org;
	Mon, 28 Dec 2026 19:39:33 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6E7BC61386;
	Mon, 28 Dec 2026 19:39:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E79B31F000DA;
	Mon, 28 Dec 2026 19:39:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798486772;
	bh=8KG2sU5hoekHzHC515KEkBhgypdtEhqWOVWN53BUucA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=RVtl1UsdH9DoapYTzOkBq2/8BDO9lxU9OrJ33LfW519V9ox7JERtimpS0QwTRH04n
	 gbYCtR7N/7vpjt7/6hV13qzjGbtsUwkwTduSnTbYQ7pTvZkpd9k3lvbuU1ZNNNUBa3
	 HXGh6dwUhsa3t1+1i6abNe4glXpj6ZWNlPSLxphpvbpOTBdpML+yHcL+xoO9a/QKcJ
	 2Zk0S96pnbJyysfs46BhZe2a8zxxkT8FkezNvTPDxhsA25Y6fKL9LtZlQZXFIioYQp
	 xpYKUbKiwMKeHS5vlmQMJJd1qm3YZtD28DFGleJgf/IU+SovxRBF5jcNGq7QFrU7aI
	 sI1mgaQQhIc7Q==
Message-ID: <c9da759b-280b-4eeb-bd6d-3a2cf91cad36@kernel.org>
Date: Mon, 28 Dec 2026 11:39:31 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ARC: mm: don't update the MMU cache for non-present PTEs
To: Pavel Kozlov <pavel.kozlov@ikmail.com>, linux-snps-arc@lists.infradead.org
Cc: Alexey Brodkin <alexey.brodkin@globalfoundries.com>,
 Pavel Kozlov <pavel.kozlov@globalfoundries.com>, stable@vger.kernel.org
References: <20261228182423.10163-1-pavel.kozlov@ikmail.com>
From: Vineet Gupta <vgupta@kernel.org>
Content-Language: en-US
In-Reply-To: <20261228182423.10163-1-pavel.kozlov@ikmail.com>
X-BeenThere: linux-snps-arc@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux on Synopsys ARC Processors <linux-snps-arc.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-snps-arc/>
List-Post: <mailto:linux-snps-arc@lists.infradead.org>
List-Help: <mailto:linux-snps-arc-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-snps-arc>,
 <mailto:linux-snps-arc-request@lists.infradead.org?subject=subscribe>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "linux-snps-arc" <linux-snps-arc-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/28/26 10:24, Pavel Kozlov wrote:
> From: Pavel Kozlov <pavel.kozlov@globalfoundries.com>
>
> The guard page mechanism (MADV_GUARD_INSTALL/MADV_GUARD_REMOVE, added in
> Linux v6.13) is broken on ARC. It corrupts the PTEs of the guarded range
> and the kernel can crash later when that memory is released.
>
> update_mmu_cache_range() calls create_tlb(), which does
>
>      pte_val(*ptep) |= (_PAGE_PRESENT | _PAGE_ACCESSED);
>
> on the PTE it is given. That is only valid for present PTEs, but guard
> pages break this assumption, generic code calls update_mmu_cache() on
> non-present PTEs in two places:
>
>     - walk_pte_range_inner() in mm/pagewalk.c, right after it installed a
>       guard marker (MADV_GUARD_INSTALL);
>     - guard_remove_pte_entry() in mm/madvise.c, right after it cleared a
>       guard marker (MADV_GUARD_REMOVE).
>
> On ARC this sets _PAGE_PRESENT in the marker, turning it into a present
> PTE with a bogus pfn. A cleared PTE becomes a present PTE with pfn 0.
>
> glibc (starting from 2.42) calls MADV_GUARD_INSTALL for every new
> thread stack with a non-zero guard size, so every such thread leaves
> a corrupted PTE in its address space. The kernel only notices this late,
> when the range is zapped and those PTEs are treated as present, for
> example by MADV_DONTNEED on thread exit, munmap or process exit. This
> can end with a kernel crash in unmap_page_range(). The bogus pfn maps
> to a struct page with garbage contents, which is then dereferenced. For
> example, ntpd creates and cancels a helper thread and oopses the kernel:
>
>    Oops
>    Path: /usr/sbin/ntpd
>    CPU: 2 UID: 0 PID: 178 Comm: ntpd Not tainted 6.18.0 #2 PREEMPT
>    Invalid Read @ 0x4082ffee by insn @ unmap_page_range+0x1e6/0x94c
>    ...
>      unmap_page_range+0x1e6/0x94c
>      madvise_vma_behavior+0x774/0xa6c
>      madvise_do_behavior+0x10e/0x224
>      do_madvise+0xa0/0xdc
>      EV_Trap+0xcc/0xd0
>
> On Linux v7.4 the system hangs with no console output instead. A minimal
> program that creates one thread and joins may crash the kernel
> (reproduced with glibc 2.44).
>
> Return early from update_mmu_cache_range() if the PTE is not present.
> There is no TLB entry or cache state to update for it. PTEs which are
> present are handled exactly as before.
>
> Tested on an HSDK 4xD board with Linux v6.13, v6.18, v7.3 and v7.4.
>
> Fixes: 662df3e5c376 ("mm: madvise: implement lightweight guard page mechanism")
> Cc: stable@vger.kernel.org # 6.13+
> Signed-off-by: Pavel Kozlov <pavel.kozlov@globalfoundries.com>

Good catch.

Acked-by: Vineet Gupta <vgupta@kernel.org>

I'll queue this up for 7.5-rcX

Thx,
-Vineet

> ---
>   arch/arc/mm/tlb.c | 7 +++++++
>   1 file changed, 7 insertions(+)
>
> diff --git a/arch/arc/mm/tlb.c b/arch/arc/mm/tlb.c
> index ed6915ba76ec..d3cd0c0664b3 100644
> --- a/arch/arc/mm/tlb.c
> +++ b/arch/arc/mm/tlb.c
> @@ -476,6 +476,13 @@ void update_mmu_cache_range(struct vm_fault *vmf, struct vm_area_struct *vma,
>   	phys_addr_t paddr = pte_val(*ptep) & PAGE_MASK_PHYS;
>   	struct page *page = pfn_to_page(pte_pfn(*ptep));
>   
> +	/*
> +	 * Nothing to preload or flush for a non-present PTE,
> +	 * create_tlb() would wrongly set _PAGE_PRESENT in it.
> +	 */
> +	if (!pte_present(*ptep))
> +		return;
> +
>   	create_tlb(vma, vaddr, ptep);
>   
>   	if (page == ZERO_PAGE(0))


_______________________________________________
linux-snps-arc mailing list
linux-snps-arc@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-snps-arc
