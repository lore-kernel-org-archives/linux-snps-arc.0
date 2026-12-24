Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AF09606A69F
	for <linux-snps-arc@archiver.kernel.org>; Thu, 24 Dec 2026 01:31:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GgxPotvO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B4KwnV0A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/O4YiktI2EJ6VNklC6l1b3p1owxsdLATfpjAHpCLYQo=; b=GgxPotvOhNTMJoFZyCH/lm0n+5
	Vuxcgx7dd94tcfDKDCKrr6a4uwmSaYZcvNBXxtMrVfHlLFNgkXqEtPDsUozJPZXYMY7b+7VtlsUPd
	1ExIxDeLstkdZ8MDikVudSf32Xd+WY4d1Syo6OJ0DQa7qVPEUAGF0BVT3GeMyGzi/EsrGyEOp+QfG
	Pwdhd8jM8g3LDglNYVIflVBGInaz5Ir7Lw6j9/0PEC1yWYJ3aQ9cayukIGMnMgf6az3vG63LHJoYt
	vtxaekbgo7LKEyNKUPXEBFzGA/AOOeiJ0MaesoFgG4u7vompWiFBsvFJSM14lh7wm2dr9GvaRO1zw
	CyfTFK9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXg0-0000000EH7b-0BiD;
	Thu, 24 Dec 2026 01:31:28 +0000
Received: from mail-ot1-x32d.google.com ([2607:f8b0:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXfs-0000000EGzO-1wo0
	for linux-snps-arc@lists.infradead.org;
	Thu, 24 Dec 2026 01:31:21 +0000
Received: by mail-ot1-x32d.google.com with SMTP id 46e09a7af769-86672d0af34so1044472a34.3
        for <linux-snps-arc@lists.infradead.org>; Wed, 23 Dec 2026 17:31:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075879; x=1798680679; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TmKsfjz409+Lw5ooI6ke/tONxbRGHoBxE59EnvZiq0A=;
        b=B4KwnV0ABvx1TLbUC++5PTLuUIa5XutrOfkaMxdfgEE9qAKLaOkvUAhDK69amPJkc2
         OaSvXmeqTq8AAZtVMOcVbiGZ2SL41uSR0kPc1I+qIB5mcdHl6Ydr2J2fwYbhGHJOYH6x
         d6oQjMUPp0TE4pDSW96BxcHXBYAuo+qN79MGFGRu7ZyQikEztwfQp42UVh1G2LvhMUMv
         Gp1N0CfFh8jG+Z+WGHu40I6pHEbtZiYi2K6176vz3jhYI8I7TJSQOUjwepSaaplx6GjT
         CDStutBPlyz7seiSfoGV1B2bTUHecesffYhIwAvOKrsRj+PEzkcWdz0GaR6578VkDevo
         ieAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075879; x=1798680679;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TmKsfjz409+Lw5ooI6ke/tONxbRGHoBxE59EnvZiq0A=;
        b=pmakOGt5uz2Q3E+wBNv3N2DpE+VpFJCKBlk8kQ1+DyFQASgj1Fs1QkJ23cB0Z5vEIs
         m0ybuFwZ+7vJC0qWsYNPhlEFuHvDvyuj6SMnB6A4ZJA3Up4pTsxMCCl2d8RsKUY7N9Dt
         yX3FOm9lRF67OLUhwH6W98qayUpFeCCAGhVM6gIDy+1k9vhmlCf09CgmH+g7uhUkp71d
         nzjN9xIA0zzGFNDFY7RaUgeZiIgDPX0EJj0NsVQEmp3TfKnlxOhO+sGZilY4v8SW79xv
         xOy+hFngqzmEuBj18BmON8b5bqR4bZlOPEYF68FdryZdepMSQbnuB3PfVfeamcnPCo/7
         OD5g==
X-Forwarded-Encrypted: i=1; AL+hErGvCJcjHvfLgQJVAs38djhiNWX2XBmNwI08mGWUjG/7XyopNV3hcxYOC4cl6Pyixt8SWhY9Nkee085p+XcKvQ==@lists.infradead.org
X-Gm-Message-State: AB4q+uFUswxSSbE95IvFqRDhQDm6RjidJbIoxvxWcLcAJUcBe6j4Q4J6
	qaKhqKXgr6Cx5Dpkwc2/Ac3sM5j0t+kD6LzlPYUNyx4vhEGj4Knb+ncK
X-Gm-Gg: AZFdTZdxgVllJMUq+/vlvY8h4wW79qE8VBaCu7KEHTTdpVhEDUcXLqR5kWPDXyPPNp5
	gdjOwfBcmM9fiSgH36K6JVwO1dc/puLSMSNtWyBvri+mrStIf4Q4HdtrFiYhfW4P2/ja5eoHbLG
	Iu2FKRNKDszn2yr/1fDqYnMwyZSaSbaf+F2ys/REZpp1oUJ1NX3pvGicJ1PrzS3IIS8iqeZ078A
	Pgd7RBDyzyuFHgT/i4z6elqaofI4Ynj36kalbAIEttwK2pE+DHsqDEUI0SBKYvTnSN/ERfgH2Ln
	w9JHRcPwCysPOs9FayQIdFdD9HKI3r7JkovPYn5C+q82OcvXnMcRgumDZhfFvgBqI3J5MN47Tqj
	yPPb/GWeNb0BDdclrURauYJKWGC7gk4c28wrGr8qdBoBKBlRSi93GXVXhu5NQ7YfJKMRZN0/Ap4
	b342++J+O8rImXJAmEoW2HDWzt+nmiympb4CE7v2MUrwBBjHeJOdtFGmP4fOGn8PBHXw6TCzq0G
	/e1muJAPYo7AbRV42u8QzspOzVHcWgTM8rlFntNeCimv2PMoQFw6W1F4b2nx8p8MybNh5Cyg/HP
	NLFB8ASgySW12Bv8JQGtbuVQuW+OIwAUeFnt9r2zpvjBTGB92GbkVpzGadRZQvezwOqMoRpGho2
	/HQILFFmI5LjjpnMfLa/Dp1RCNJIa9QFEwbyEaruReVRy690I1xwZiZD3mBEbsDxszl5tVI0w7F
	g60HpDWZwNqDIN
X-Received: by 2002:a05:6830:2b29:b0:865:c53f:2d1e with SMTP id 46e09a7af769-866840bed12mr5732247a34.26.1798075879317;
        Wed, 23 Dec 2026 17:31:19 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:18 -0800 (PST)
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
Subject: [PATCH 02/12] clocksource/drivers/timer-sp804: Release the clocks of unused timers
Date: Thu, 24 Dec 2026 01:30:18 +0000
Message-ID: <20261224013057.3518964-16-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_173120_518476_E4CDB405 
X-CRM114-Status: GOOD (  13.75  )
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

Integrator/CP has three timers and the driver uses two. For the third one
integrator_cp_of_init() unmaps the registers but keeps the reference to
the clock. The same happens when a timer has no interrupt, here and in
sp804_of_init(). A failed clock lookup leaves the registers mapped.

Release both. When the clock cannot be enabled, sp804_get_clock_rate()
has already put it, so leave these paths alone.

Fixes: 870e2928cf33 ("ARM: integrator-cp: convert use CLKSRC_OF for timer init")
Fixes: 7a0eca712118 ("ARM: timer-sp: convert to use CLKSRC_OF init")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-sp804.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/clocksource/timer-sp804.c b/drivers/clocksource/timer-sp804.c
index d69858427359..b1790edef6b8 100644
--- a/drivers/clocksource/timer-sp804.c
+++ b/drivers/clocksource/timer-sp804.c
@@ -318,8 +318,12 @@ static int __init sp804_of_init(struct device_node *np, struct sp804_timer *time
 		clk2 = clk1;
 
 	irq = irq_of_parse_and_map(np, 0);
-	if (irq <= 0)
+	if (irq <= 0) {
+		if (clk2 != clk1)
+			clk_put(clk2);
+		clk_put(clk1);
 		goto err;
+	}
 
 	sp804_clkevt_init(timer, base);
 
@@ -383,14 +387,15 @@ static int __init integrator_cp_of_init(struct device_node *np)
 	clk = of_clk_get(np, 0);
 	if (IS_ERR(clk)) {
 		pr_err("Failed to get clock\n");
-		return PTR_ERR(clk);
+		ret = PTR_ERR(clk);
+		goto err;
 	}
 
 	/* Ensure timer is disabled */
 	writel(0, base + arm_sp804_timer.ctrl);
 
 	if (init_count == 2 || !of_device_is_available(np))
-		goto err;
+		goto err_put_clk;
 
 	sp804_clkevt_init(&arm_sp804_timer, base);
 
@@ -402,7 +407,7 @@ static int __init integrator_cp_of_init(struct device_node *np)
 	} else {
 		irq = irq_of_parse_and_map(np, 0);
 		if (irq <= 0)
-			goto err;
+			goto err_put_clk;
 
 		ret = sp804_clockevents_init(base, irq, clk, name);
 		if (ret)
@@ -411,6 +416,8 @@ static int __init integrator_cp_of_init(struct device_node *np)
 
 	init_count++;
 	return 0;
+err_put_clk:
+	clk_put(clk);
 err:
 	iounmap(base);
 	return ret;
-- 
2.56.1


_______________________________________________
linux-snps-arc mailing list
linux-snps-arc@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-snps-arc
