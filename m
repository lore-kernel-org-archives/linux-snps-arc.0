Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55830606A31F
	for <linux-snps-arc@archiver.kernel.org>; Sun, 27 Dec 2026 14:11:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VCCXEVGU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=w3reV6tx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TXUYh3lc46vVqOND7nDIWee94OuHIAC93f69Tttd/Lw=; b=VCCXEVGURFeqxHU31NJefU3St1
	4+0yl6tFhUIDoZOHaA/qhfLx4dqNRt+PCaLywbimqPEznPWhOT+0cgp0ZyLJk6/YDC0S7ltUVd1DG
	WB1NuIy9+FI8XcRdwnokLpl0jQ72DeSVPn7TbND9V6QZWkytvhJkFYOJMyXEWqBW/Zb+bnkDoV0me
	jWML4cAwmdJ7PSqtJPKul8Ium4NfufpEZng6s8mfyS+XyZvcJCAHqDEdrLgpv5WzePi4O1mEpA8Yf
	LFxLFvokaQ04EPb4uusXZbWOVW1BQYU3FkCfRXsd0bpe/7d7c8J9/K6rj4utPCjzpemQlAZ4BdMdn
	EUC0VzpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhoy9-00000000kdJ-27YD;
	Sun, 27 Dec 2026 14:11:29 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhoy7-00000000kct-0J53;
	Sun, 27 Dec 2026 14:11:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=fLEgqUdBIbE6apXhN4VqEkFS8VStDyMuQeMUC/4mkBI=; b=w3reV6txK5jMQIG5qf+LtZ0mhs
	C8UEOXirooaoX4+0y1yDHOnzkUwi/WB1R+D7oqV0silhQs/1O3KOERv5TFGr+tkQzRkP3WnAGblPZ
	51X/Mm9IDtMg8F3sYzNta7+X9KtcPI/C0eV+EZIDDQOpjFSJSPkmwSSf4cr9JoQhNUC9pWUlbOMln
	wCWwoF8RTvZP358TgDiU8nQQf6ZrkSBNBdTfcQeJxpUscovNiKP+rdC1j0m86hvzcpmT1TLyyFAR9
	OUeFFDPClGDHNFUg+VT0a+4wBopuJFbBheBNXQmR6H473A0Gt/LROFzjQ5z5E9Q1ystyQySQYLh3Z
	bdxLAQJQ==;
From: Heiko Stuebner <heiko@sntech.de>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Yuho Choi <oss.patchbox@gmail.com>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, Linus Walleij <linusw@kernel.org>,
 Alexander Kochetkov <al.kochet@gmail.com>,
 Srinivas Kandagatla <srini@kernel.org>, Vineet Gupta <vgupta@kernel.org>,
 linux-snps-arc@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-samsung-soc@vger.kernel.org, imx@lists.linux.dev,
 linux-arm-msm@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, Yuho Choi <oss.patchbox@gmail.com>
Subject: Re: [PATCH 08/12] clocksource/drivers/rockchip: Put the clocks on init errors
Date: Sun, 27 Dec 2026 15:11:14 +0100
Message-ID: <1S74tKlRRVijnVZfIPHHLQ@sntech.de>
In-Reply-To: <20261224013057.3518964-22-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
 <20261224013057.3518964-22-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_061127_318601_BDF26683 
X-CRM114-Status: UNSURE (   8.34  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-snps-arc@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux on Synopsys ARC Processors <linux-snps-arc.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-snps-arc/>
List-Post: <mailto:linux-snps-arc@lists.infradead.org>
List-Help: <mailto:linux-snps-arc-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-snps-arc>,
 <mailto:linux-snps-arc-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-snps-arc" <linux-snps-arc-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QW0gRG9ubmVyc3RhZywgMjQuIERlemVtYmVyIDIwMjYsIDAyOjMwOjI0IE1pdHRlbGV1cm9ww6Rp
c2NoZSBOb3JtYWx6ZWl0IHNjaHJpZWIgWXVobyBDaG9pOgo+IFRoZSBlcnJvciBwYXRoIG9mIHJr
X3RpbWVyX3Byb2JlKCkgYW5kIHJrX3RpbWVyX2NsZWFudXAoKSBkaXNhYmxlIHRoZSB0d28KPiBj
bG9ja3Mgb2YgdGhlIHRpbWVyIGJ1dCBkbyBub3QgcHV0IHRoZW0uCj4gCj4gUHV0IHRoZW0gYXMg
d2VsbC4KPiAKPiBGaXhlczogNDY4YjhjNGNmMzk2ICgiY2xvY2tldmVudHM6IHJvY2tjaGlwOiBB
ZGQgcm9ja2NoaXAgdGltZXIgZm9yIHJrMzI4OCIpCj4gRml4ZXM6IDVlMGEzOWQwZjcyNyAoImNs
b2Nrc291cmNlL2RyaXZlcnMvcm9ja2NoaXBfdGltZXI6IEltcGxlbWVudCBjbG9ja3NvdXJjZSB0
aW1lciIpCj4gU2lnbmVkLW9mZi1ieTogWXVobyBDaG9pIDxvc3MucGF0Y2hib3hAZ21haWwuY29t
PgoKUmV2aWV3ZWQtYnk6IEhlaWtvIFN0dWVibmVyIDxoZWlrb0BzbnRlY2guZGU+CgpUaG91Z2gg
SSBndWVzcyBpbiBhIHJlYWwgd29ybGQgc2NlbmFyaW8sIHRoaXMgd29uJ3QgbWF0dGVyIG11Y2gu
CgpJZiB0aGUgY2xvY2tzb3VyY2UgZG9lcyBub3QgY29tZSB1cCBiZWNhdXNlIHRoZSBjbG9jayBj
b250cm9sbGVyIGZhaWxlZCwKdGhlIHN5c3RlbSB3aWxsIGhhdmUgd2F5IGh1Z2VyIHByb2JsZW1z
IGFuZCBub3QgZG8gYW55dGhpbmcgYXQgYWxsLgoKCkhlaWtvCgoKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXNucHMtYXJjIG1haWxpbmcgbGlz
dApsaW51eC1zbnBzLWFyY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRl
YWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtc25wcy1hcmMK
