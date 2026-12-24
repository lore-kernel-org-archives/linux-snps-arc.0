Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03D9F606A33A
	for <linux-snps-arc@archiver.kernel.org>; Thu, 24 Dec 2026 01:31:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aIeHCObi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=twLmy3PY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Emyxa786kAYmJqzJ2HqoTzTkle62SKqEUQ650ndVZSE=; b=aIeHCObiYQHA+P26U28P+6887T
	YbnLy8KbPZz961SewnUvSPOhU04fllx5jHBkzX+MAIBRhxKy5BnmbgJKvDDYrNS7rNPuHmXXB7Kn2
	XbI5WmShh/hFR6rj68qPTn6VHnSWcpccYhv3nJ5W5gsunU25uSj84tQSds9MQ/Ope/3vt5bWJhQVp
	2TZ9Hl7FBcBsz4mqVDDGnpvUy0ymP17KGwGtFR5FsrbyKs8qKIAxFc3GW/zlVYeZ/YAi5d6aPBDeq
	NwYrNMOmM7wETStWyJ1e1VYG2LcFofns6I4hfJSBODKo9xoBok5wUCCpakr3RtLEJK4L/1FkfKpnN
	NJtbAzqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXfr-0000000EGz4-37IK;
	Thu, 24 Dec 2026 01:31:19 +0000
Received: from mail-ot1-x32f.google.com ([2607:f8b0:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXfp-0000000EGwT-0oVA
	for linux-snps-arc@lists.infradead.org;
	Thu, 24 Dec 2026 01:31:18 +0000
Received: by mail-ot1-x32f.google.com with SMTP id 46e09a7af769-865d82bfaecso1446663a34.1
        for <linux-snps-arc@lists.infradead.org>; Wed, 23 Dec 2026 17:31:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075876; x=1798680676; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K52UFawL49TJMbGFsQWEgaDQVLKwwGjJdf8dx6K8kP4=;
        b=twLmy3PYe9bd7AFKE9+9/Lb8h75S5TRfXMCOxCsJC/ncP5nX2xqWm7NvhOWdLvaM6w
         MT2Yb1REK2TncW9FKhpgKsDuvW5wtu4YgppobxLWS4uKzV/l+MQny9CzvjWm/EBbF9Ha
         6iAoQhA78RL93wPRbfEaZVh4yU1KcM0fJcvvJFcXU1Dhc+WQTnR1QTrTBC6C8PoBm0VF
         SVJfDzeIW02/MXUYoX6/pzxAeLjscx6Po6E9pwwfd/bT0TGbKx1rxnp6rV3mxaRzpo2I
         HWupZt9ss81b8O06/W5zVbTgx/xVBTRbe3mNaTe5wahIR82SmjkKSPKYXxrjfcpeD4kP
         cZHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075876; x=1798680676;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K52UFawL49TJMbGFsQWEgaDQVLKwwGjJdf8dx6K8kP4=;
        b=hIrqZinOBVxXNfwmjx0Z+buBmMSZBLbg87marH7lM//MCmThXJd61IWqipr+XWuTbc
         vy7yuQjLD+4mnKJNAZzWLvD4QKr8jAHc8mYoKcFGNu0NI0sjUNSjgK88WZ/0cqjnMkej
         bkSKVMljmRHu5q5Pe9yxHwTzwS+gyHOgrNi+HWzon5qZvDjjQFwNSpgllM/CvsF1mRZH
         GZdISONP/qbTo8mRH+Zqw5G0ZzfCCiuo0cub28GFTF1XdFCTXSEl7+u6wm7Z+0vMtRee
         4U/1l9QY6XI5+sKe81lcZoFGIAD2AV9siqvrV73VcVGnfaUQcwwHwUlG9OFh2x7c5Yjw
         JSNA==
X-Forwarded-Encrypted: i=1; AL+hErHDBMJS2BDJtog/Rdr8gZc7/BHdTXtKCfbzAc0DMLq4XYZ0S+zGuofnBM/ROaPR3PoKFf9c/RAAsm54cGyF3A==@lists.infradead.org
X-Gm-Message-State: AB4q+uEP5Fw7Q27jWT8TTnVgerhC20LwHSLeFiBjvVYrS0mAQ8fx0zCJ
	OSNOvpUu6wyBInPgyKANHn4QJVocrveGMadDJqOGp/2c3A6reO/9Qy/J
X-Gm-Gg: AZFdTZcQViAhZKFnM9ImlXa8s3gdvivASjAYxd2P4Zv6aR022hvzQWI8wBMxOflnXAe
	8XI1Zl/lPsyEjrzVmlURcH9q2d8upSx0GSDl11GBC4LmDa8kcydENfqiBkSmEc6PHJRK6gp5i1J
	jQI8sPt48+ykwBrFU3DgDv22q+f5Ih5CHLbqLAwmMyXARPGKfwAAgaPfo1lwMPWTfLXoGqSsQ+A
	iFkyTKPzG1FlhB6lnb5A8HC4kdwhZ2f0UixvR4PhCuRIYJ/HSQnBYKIhPi6WT+CCjMjdhOumU2k
	XAVaVEn4h9WgCbIMOma7ZoxRg72F+lvMmDuwVje3piyXy3/QSfwBzruQLN2PmWBJp9rGPVcPiL2
	Lnm6riExdla7tn+KpxT7qoxReeVlmILnIWRjGz9aqcT8BrKKC1npCQSbzCDowbxBHG7kBhHRbdW
	A9RWOkUk5XjVTOD+aRmronyxdtW8Hwv2IV9vRHrfdI20BWxKM1fn0Exs5hNu7dc+sZeE6ZlUAMh
	6rJ/iFU0Gngvr14iKTBTtBYfiGkD5TCY2rC3zjUpEiIhS6mTdCmpbEErravFaRE6qOWT9AJuVw9
	av4TgcsyFzQBTB0b9BqtxcBVcOe53khlv6+Bq/vw6q5IRosR60CoxeBEU3QbrtrqzxU346pz/Xf
	Gs4l5J459eaTwBXV6vDmFOn88qsR4eGHBt3Oo0flATDWUu2KxZGBAJ67IxsP5yxA52rLUcZ4oDf
	CQl/nEXV60Ifq0
X-Received: by 2002:a05:6830:3e04:b0:866:73e8:f747 with SMTP id 46e09a7af769-8668400fc39mr7899333a34.16.1798075876105;
        Wed, 23 Dec 2026 17:31:16 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:15 -0800 (PST)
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
Subject: [PATCH 01/12] clocksource/drivers/exynos_mct: Put the tick clock after reading its rate
Date: Thu, 24 Dec 2026 01:30:17 +0000
Message-ID: <20261224013057.3518964-15-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_173117_244379_D310676A 
X-CRM114-Status: UNSURE (   9.23  )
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

exynos4_timer_resources() gets the "fin_pll" clock only to read its rate
and never puts it again.

Put it once the rate is known.

Fixes: 415ac2e240f7 ("clocksource: mct: use fin_pll clock as the tick clock source for mct")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/exynos_mct.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clocksource/exynos_mct.c b/drivers/clocksource/exynos_mct.c
index da09f467a6bb..659629d5b584 100644
--- a/drivers/clocksource/exynos_mct.c
+++ b/drivers/clocksource/exynos_mct.c
@@ -518,6 +518,7 @@ static int __init exynos4_timer_resources(struct device_node *np)
 	if (IS_ERR(tick_clk))
 		panic("%s: unable to determine tick clock rate\n", __func__);
 	clk_rate = clk_get_rate(tick_clk);
+	clk_put(tick_clk);
 
 	mct_clk = of_clk_get_by_name(np, "mct");
 	if (IS_ERR(mct_clk))
-- 
2.56.1


_______________________________________________
linux-snps-arc mailing list
linux-snps-arc@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-snps-arc
