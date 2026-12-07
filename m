Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CD07606A686
	for <linux-snps-arc@archiver.kernel.org>; Mon,  7 Dec 2026 16:59:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pgjGIccY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CZEDx2KQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=yP5/fGuZYvvCYZlHu0DSXQUn0rYDJ64DffV6HEGXiA0=; b=pgjGIccYYFtkFoQz7Z/ERREuZn
	KbKCUZ7VU3j6M20X1d6giBVYtwHV3mocWWsGZJ9Up++EOP8QK9Q/J26ek0g+PyKuPDCP0uQzHchKM
	zq8D2xDQqd6VeKf5hH2vKiPy+0VcFHLeWwYUS16tm540qKyhhLA5gNjA6XMVzRmOTUV0AHE/KoVf8
	vqUP1ovPokfEY737zUVQ4aZByGoAmM6Oq2Il4eQhEe+KwoAmm7wmsMOYI2ZLm90t0rfRol0BRBAh3
	/WGVTW3MZk8PwJ6AaqKJY7eLc/UcRk3GYKnKX0thXPK22+xTO/fzAgoiVtlHvuv0O636Hd0a6kttG
	q0gBYAZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac3c-00000006bC7-3lR2;
	Mon, 07 Dec 2026 16:59:20 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xac3b-00000006bBf-2otL;
	Mon, 07 Dec 2026 16:59:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0BA5440537;
	Mon,  7 Dec 2026 16:59:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88EBD1F0093B;
	Mon,  7 Dec 2026 16:59:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796662758;
	bh=8ljWqDQt2iWp7c2DlonLIPKxdl9r46leqfocjEK4eyA=;
	h=From:To:Cc:Subject:Date;
	b=CZEDx2KQu0ZbUqQmEsWwO7ZyhnA81DEiIjEIay5NUH04WZXmL/wp+CjBG17IZpZhR
	 JARCRvrqotpN9ydYmg7/LSLiBubwY4ZOIVOluyO/SSY2EEGYGqC9kv6HMm0sDc2gl+
	 Mx5k7xLIcG1+gsSPKqfwcrOhTzevkJyhXPjErjM6q+BqAHPPymiY/TFRkcodFAqciT
	 7iL6EmfMH0BU/QialcUW7EM1ui/Vv8FmmZzcpGEN20llsmPkg2W+85pmlGdmaGqDlx
	 roOWfiw6V6AHxnL6ReLYEu3kDfjwMBZkvXwGnWtseRVuzB7VUYvXmL6uVbtMZM5s1z
	 m22FDsPN3p1lQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Alan Cox <alan@redhat.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Dongliang Mu <dzm91@hust.edu.cn>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Ingo Molnar <mingo@elte.hu>,
	Jingchang Lu <b35083@freescale.com>,
	Jiri Slaby <jirislaby@kernel.org>,
	Ke Zhang <m202171830@hust.edu.cn>,
	linux-serial@vger.kernel.org,
	linux-snps-arc@lists.infradead.org,
	Michael Walle <michael@walle.cc>,
	Mika Westerberg <westeri@kernel.org>,
	Stefan Roese <sr@denx.de>,
	Vineet Gupta <vgupta@kernel.org>,
	Yegor Yefremov <yegorslists@googlemail.com>
Subject: [PATCH 00/10] serial: Fix 10 critical and high bugs across serial drivers
Date: Mon,  7 Dec 2026 16:58:17 +0000
Message-ID: <20261207165913.619240-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlc2UgaXNzdWVzIHdlcmUgcmVwb3J0ZWQgYnkgU2FzaGlrby4KClRoaXMgc2VyaWVzIGFkZHJl
c3NlcyB0ZW4gY3JpdGljYWwgYW5kIGhpZ2ggaXNzdWVzIGFjcm9zcyBtYTM1ZDEsCjgyNTAsIGZz
bF9scHVhcnQsIGFuZCBhcmNfdWFydCwgZ3JvdXBlZCBieSBkcml2ZXIuICBUaGUgZml4ZXMgY292
ZXIKYWxpYXMgYm91bmRzLCBjbG9jayB2YWxpZGF0aW9uLCBJUlEgbG9ja2luZyBhbmQgc3lzcnEg
aGFuZGxpbmcsCmNvbnNvbGUgc2VjdGlvbiBtaXNtYXRjaGVzLCBJUlEgaGFzaCBsb2NraW5nLCBH
UElPIGFuZCBETUEgcG9pbnRlcgp0ZWFyZG93biwgcG9ydCBhcnJheSBjbGVhbnVwLCBhbmQgQVJD
IFVBUlQgcmVtb3ZhbCBhbmQgZXJyb3IgcGF0aHMuCgpDYzogIklscG8gSsOkcnZpbmVuIiA8aWxw
by5qYXJ2aW5lbkBsaW51eC5pbnRlbC5jb20+CkNjOiBBbGFuIENveCA8YWxhbkByZWRoYXQuY29t
PgpDYzogQW5keSBTaGV2Y2hlbmtvIDxhbmRyaXkuc2hldmNoZW5rb0BsaW51eC5pbnRlbC5jb20+
CkNjOiBEb25nbGlhbmcgTXUgPGR6bTkxQGh1c3QuZWR1LmNuPgpDYzogR3JlZyBLcm9haC1IYXJ0
bWFuIDxncmVna2hAbGludXhmb3VuZGF0aW9uLm9yZz4KQ2M6IEhlbWFudGggU2VsYW0gPGhlbWFu
dGguc2VsYW1AZ21haWwuY29tPgpDYzogSW5nbyBNb2xuYXIgPG1pbmdvQGVsdGUuaHU+CkNjOiBK
YWNreSBIdWFuZyA8eWNodWFuZzNAbnV2b3Rvbi5jb20+CkNjOiBKaW5nY2hhbmcgTHUgPGIzNTA4
M0BmcmVlc2NhbGUuY29tPgpDYzogSmlyaSBTbGFieSA8amlyaXNsYWJ5QGtlcm5lbC5vcmc+CkNj
OiBLZSBaaGFuZyA8bTIwMjE3MTgzMEBodXN0LmVkdS5jbj4KQ2M6IGxpbnV4LWFybS1rZXJuZWxA
bGlzdHMuaW5mcmFkZWFkLm9yZwpDYzogbGludXgtc2VyaWFsQHZnZXIua2VybmVsLm9yZwpDYzog
bGludXgtc25wcy1hcmNAbGlzdHMuaW5mcmFkZWFkLm9yZwpDYzogTWljaGFlbCBXYWxsZSA8bWlj
aGFlbEB3YWxsZS5jYz4KQ2M6IE1pa2EgV2VzdGVyYmVyZyA8d2VzdGVyaUBrZXJuZWwub3JnPgpD
YzogU2hhbi1DaHVuIEh1bmcgPHNjaHVuZ0BudXZvdG9uLmNvbT4KQ2M6IFN0ZWZhbiBSb2VzZSA8
c3JAZGVueC5kZT4KQ2M6IFZpbmVldCBHdXB0YSA8dmd1cHRhQGtlcm5lbC5vcmc+CkNjOiBZZWdv
ciBZZWZyZW1vdiA8eWVnb3JzbGlzdHNAZ29vZ2xlbWFpbC5jb20+CgpMZWUgSm9uZXMgKDEwKToK
ICBzZXJpYWw6IG1hMzVkMTogVmFsaWRhdGUgc2VyaWFsIGFsaWFzIGluZGV4IGluIG1hMzVkMXNl
cmlhbF9wcm9iZSgpCiAgc2VyaWFsOiBtYTM1ZDE6IFNldCBhbmQgdmFsaWRhdGUgdWFydGNsayBm
b3IgcG9ydCAwIGluIHByb2JlCiAgc2VyaWFsOiBtYTM1ZDE6IEhvbGQgcG9ydCBsb2NrIGFjcm9z
cyBJUlEgaGFuZGxlciBhbmQgZml4IHN5c3JxCiAgc2VyaWFsOiBtYTM1ZDE6IFJlbW92ZSBfX2lu
aXQgZnJvbSBtYTM1ZDFzZXJpYWxfY29uc29sZV9zZXR1cCgpCiAgc2VyaWFsOiA4MjUwOiBIb2xk
IGhhc2hfbXV0ZXggYWNyb3NzIHNlcmlhbF9saW5rX2lycV9jaGFpbigpCiAgc2VyaWFsOiA4MjUw
OiBDbGVhciB1YXJ0LT5ncGlvcyBvbiB1bnJlZ2lzdGVyIGFuZCByZWdpc3RyYXRpb24gZmFpbHVy
ZQogIHNlcmlhbDogZnNsX2xwdWFydDogQ2xlYXIgRE1BIGNoYW5uZWwgcG9pbnRlcnMgaW4KICAg
IGxwdWFydF9kbWFfc2h1dGRvd24oKQogIHNlcmlhbDogZnNsX2xwdWFydDogQ2xlYXIgbHB1YXJ0
X3BvcnRzIGVudHJ5IG9uIHByb2JlIGVycm9yIGFuZCByZW1vdmUKICBzZXJpYWw6IGFyY191YXJ0
OiBJbXBsZW1lbnQgcmVtb3ZlIGNhbGxiYWNrIGFuZCBjbGVhciBtZW1iYXNlIG9uCiAgICBmYWls
dXJlCiAgc2VyaWFsOiBhcmNfdWFydDogQXZvaWQgc3RvcmluZyBFUlJfUFRSIGluIHBvcnQtPm1l
bWJhc2UKCiBkcml2ZXJzL3R0eS9zZXJpYWwvODI1MC84MjUwX2NvcmUuYyB8ICA5ICsrKysrKyst
CiBkcml2ZXJzL3R0eS9zZXJpYWwvYXJjX3VhcnQuYyAgICAgICB8IDI5ICsrKysrKysrKysrKysr
KysrKystLS0tLS0KIGRyaXZlcnMvdHR5L3NlcmlhbC9mc2xfbHB1YXJ0LmMgICAgIHwgMTAgKysr
KysrKy0tCiBkcml2ZXJzL3R0eS9zZXJpYWwvbWEzNWQxX3NlcmlhbC5jICB8IDMzICsrKysrKysr
KysrKysrKysrKy0tLS0tLS0tLS0tCiA0IGZpbGVzIGNoYW5nZWQsIDYwIGluc2VydGlvbnMoKyks
IDIxIGRlbGV0aW9ucygtKQoKLS0gCjIuNTYuMS45MTUuZzY5ZDVlYzcyOTgtZ29vZwoKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LXNucHMtYXJj
IG1haWxpbmcgbGlzdApsaW51eC1zbnBzLWFyY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9s
aXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtc25wcy1hcmMK
