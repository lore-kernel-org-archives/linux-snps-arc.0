Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFE8E606A691
	for <linux-snps-arc@archiver.kernel.org>; Thu, 24 Dec 2026 01:32:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gFltCYWq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zL/hoJga
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Z2S/TrFzrSeceKSULwiJBz25VwcxbK6Tlo9GmM2J3Iw=; b=gFltCYWqexTrSFizSxdWfAVLV9
	xV2N++C4wtVCLgEl8bdHJayYKqYuwjLBNTbmCSt4Yp6gYkI9aWI+wFeqcKVuc7OYSWBNgRv0OCrXh
	O7JXdcmL5BN4ottoUFZ+GL3Cs2NrPTzBTfiKlOWrYD7A/e1ZWPv32wR9f6wsVt1TLWcyKQXpNtujx
	f2iWOIsn9ojnhp96NpVmBe3BmHooXkEPb/8GsilNqinoIPcoRrdk9rSBD/bNoiCfGJQIXdIjSX71X
	LDg21/mWfb8kf1qYjr29GAls179yK0RNj546wDG7RLtojyohVMexArCG39cyg2e0kW4gdZsujn0Mw
	/Ib9TtiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXgq-0000000EHpA-2UFn;
	Thu, 24 Dec 2026 01:32:20 +0000
Received: from mail-oo1-xc2c.google.com ([2607:f8b0:4864:20::c2c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXg8-0000000EHFN-1QOt
	for linux-snps-arc@lists.infradead.org;
	Thu, 24 Dec 2026 01:31:38 +0000
Received: by mail-oo1-xc2c.google.com with SMTP id 006d021491bc7-732d3364b75so1367068eaf.3
        for <linux-snps-arc@lists.infradead.org>; Wed, 23 Dec 2026 17:31:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075895; x=1798680695; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/9zYfrDMyHO+QjS5ZY9MMqB+06g2D9a1hyfG6rqJDtI=;
        b=zL/hoJgagPadsFbYapUqP05RLyANoeh/S7RtEDMWJDEXlbtpILxXQO1GGKpkW/vsNq
         2+XDNvKz0BPDndflcT6sCs2x4famGptEVF6GNSUvWNlIj5yVNWKG+piS4Mad3VLnNl7w
         eWZY0os2ENFlsKiX5hOXVzBEwoRTLxfLBW4LqViV8ZrlAe/fsAwBMsHoL3GiLmwTVani
         y6OSatX2toTaHavQwmmbvubr0pRczcNZwJgtYNMFHK3aI5Ejsh2sOQt4oLUzUg/8hvl7
         +FCpxyQaNTbiwp+I2i7rubCF2MUbq2sUQuKZIh4MIFPsdYLVUKgHzUzt95ogREmB+Xhn
         jC+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075895; x=1798680695;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/9zYfrDMyHO+QjS5ZY9MMqB+06g2D9a1hyfG6rqJDtI=;
        b=Ixpjj/LWhEN9gPC0hVInnpK4+Rnws/Apx0eHFe5SC1rqgjkuK2UGQtbJ/Ts7AhMLpo
         BEGJXA1ffwSgwztV8II0uPw0Q7A1ucTkCNdRV8qbXqXiywYAn9hxzPee47FDw+Pj5/i7
         Fr49zQpmUzjsIM0nu2Iz2rKlopfL2J1D3gwnGRKqlT5COCLq4gEyk15yH4b43AavhLUv
         bfdRR5do5WOC9v9FZF6Sy4rjN0q9mi4BcVw7LYemCwW71h7U6LjHfoNVt2XVqkw7j5wj
         lzS6in7LSELqZWMNCXK/2U2MN3iygPNfwNEA9aVQr92oJ1TssRKrxUUFp2h32v8CxM+z
         l0Uw==
X-Forwarded-Encrypted: i=1; AL+hErEL5np28s7pZ9VyyaHGj61Y4J9jZO5ROJtTYeoP7C3vQ+WqiAy9ry6REJEN/dAyU0gJO13z4Ccu+wKvVNKaCQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uF7TXaTvtbNIedqT68UAQZ2l5ALap+wRpavNOzck3Opd+IeLhif
	ebNF+MaxFIDjkrWGgW3NVyH7dp8StuKWZV1Q3K9COv7gp91HOEUgCUj6
X-Gm-Gg: AZFdTZf3WBaw+8fSXnzTy8BLYF0MMnQHAp4cerBQ/jD0kyKZpGzDNrk+W4ZU8oCTgHY
	5GMieTFYqbHeGc3ZhCZ2UorPPW3r1NoNMt9L0Q3aIJiG35it++qixErTN8JVkzeDtNrXSDGYISW
	TTjRGMbbYMq9M2eRm2yHtKoGFK0d7aNH0nvBHATXPvA5sQJZci7NanN075j6Bss8oBoVgJOOMl7
	pRjsZb14hiSetGpj7lWPBAvTkiLtXA+6P34QWwnVSJP6i9dd05N5bmCWyscCdkiyyhLPE+UyNZ0
	eJIgrTz9vyWkFMTClsHe4MeFAKHMu/PuEYFJTo4zGNG5OUg1LeCfACXI29LBvYB2TZoJxBaX78P
	V0bUBbEibAnjzh1k/yQ5WlVVGy8wxRCubH5xgN3eJFQDuu1N7Ur2YQ0XcNaWszbB3DDGx9FnbRh
	WLW+RJjGTSc7OwL5KpMOIr7c52DAUi6kaR+7zjiWH2zZ5gGi2nZiXL7TSyYtx775Mjqjybf4BdX
	c9hxjwhx8ruashiZCvxrYqtmuUxo0hfcigfj/8L5uL4kJT2Xae56TYsgVz5t4TT8iMXyydYFZMQ
	PJL2QRmEWaiTVk9D3JFJKUd8WPWpzPN/0Ci70aPYuXS581XUdYaDXtpLqSFcLvqoQI5G+js49Dj
	KPsECPdQl3TSk+YXjsakCYac7Wukxsd1lSWCopA8kiD33UOwSBK3/6vcLMw/vr1J0GcN9zJ+ZWg
	daI6FfZjaCbpFD
X-Received: by 2002:a05:6820:1391:b0:71a:e389:9270 with SMTP id 006d021491bc7-73ac82668b5mr5599096eaf.79.1798075895444;
        Wed, 23 Dec 2026 17:31:35 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:34 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: Patrice Chotard <patrice.chotard@foss.st.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Linus Walleij <linusw@kernel.org>,
	Alexander Kochetkov <al.kochet@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Vineet Gupta <vgupta@kernel.org>,
	linux-snps-arc@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 10/12] clocksource/drivers/timer-ti-dm: Release the systimer clocks on errors
Date: Thu, 24 Dec 2026 01:30:26 +0000
Message-ID: <20261224013057.3518964-24-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_173136_394750_904BFE4B 
X-CRM114-Status: GOOD (  12.81  )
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-snps-arc" <linux-snps-arc-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dmtimer_systimer_init_clock() does not put the clock when it cannot be
enabled or has no rate. When this happens for the interface clock,
dmtimer_systimer_setup() also returns with the functional clock enabled
and referenced.

Release both.

Fixes: 52762fbd1c47 ("clocksource/drivers/timer-ti-dm: Add clockevent and clocksource support")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-ti-dm-systimer.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/clocksource/timer-ti-dm-systimer.c b/drivers/clocksource/timer-ti-dm-systimer.c
index 3804c1234522..185e97d141dc 100644
--- a/drivers/clocksource/timer-ti-dm-systimer.c
+++ b/drivers/clocksource/timer-ti-dm-systimer.c
@@ -340,12 +340,13 @@ static int __init dmtimer_systimer_init_clock(struct dmtimer_systimer *t,
 
 	error = clk_prepare_enable(clock);
 	if (error)
-		return error;
+		goto err_put;
 
 	r = clk_get_rate(clock);
 	if (!r) {
 		clk_disable_unprepare(clock);
-		return -ENODEV;
+		error = -ENODEV;
+		goto err_put;
 	}
 
 	if (is_ick)
@@ -356,6 +357,11 @@ static int __init dmtimer_systimer_init_clock(struct dmtimer_systimer *t,
 	*rate = r;
 
 	return 0;
+
+err_put:
+	clk_put(clock);
+
+	return error;
 }
 
 static int __init dmtimer_systimer_setup(struct device_node *np,
@@ -390,7 +396,7 @@ static int __init dmtimer_systimer_setup(struct device_node *np,
 
 	error = dmtimer_systimer_init_clock(t, np->parent, "ick", &rate);
 	if (error)
-		goto err_unmap;
+		goto err_fck;
 
 	if (dmtimer_systimer_revision1(t)) {
 		t->irq_stat = OMAP_TIMER_V1_STAT_OFFSET;
@@ -418,6 +424,9 @@ static int __init dmtimer_systimer_setup(struct device_node *np,
 
 	return 0;
 
+err_fck:
+	clk_disable_unprepare(t->fck);
+	clk_put(t->fck);
 err_unmap:
 	iounmap(t->base);
 
-- 
2.56.1


_______________________________________________
linux-snps-arc mailing list
linux-snps-arc@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-snps-arc
