Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06F80606A31F
	for <linux-snps-arc@archiver.kernel.org>; Thu, 24 Dec 2026 01:32:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LPZAowDX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XHpO1SkJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zUEpy2M1rry0pPhB+cxvF5R+f6e1U7IZSBZArCkogRo=; b=LPZAowDXJGk1fmrkZ5FR1B8nRn
	pjXTH6MNRb7WlUrpnVJOfYI9qOgMBFggUm1E1BMnpLhbISJSi3+0kcXjoHGCjWb5B2V2xeiXLx1jK
	EDn27kWPSUDov5hZTnBBLJOoMkjqn7nwHtzPeXFZlxQ6HP0YxVts/rCwDWTzHm9sjEWcIiszqcVJ5
	sLaIVCZm1rsXnxOyhzONseNoZvJow0DP7hMlq1FOsptCOUBdXM2pT4aC2eCdgLfHBg8uOnkflEM19
	IsetpU/sTxyfH13TWxn+4ilxEs0+4JU8h6n7anKmNtrXAHd9DlH54fqAd7u7xsbOifabazB6yYeSS
	YwzagLgg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXhK-0000000EIK6-24EW;
	Thu, 24 Dec 2026 01:32:50 +0000
Received: from mail-ot1-x32e.google.com ([2607:f8b0:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXgB-0000000EHK2-329E
	for linux-snps-arc@lists.infradead.org;
	Thu, 24 Dec 2026 01:31:44 +0000
Received: by mail-ot1-x32e.google.com with SMTP id 46e09a7af769-86658ca4d68so1581020a34.3
        for <linux-snps-arc@lists.infradead.org>; Wed, 23 Dec 2026 17:31:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075899; x=1798680699; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0/GM6ndOagr0ncw/0GwCgLfSxbb9AK2XinsIApxAYOQ=;
        b=XHpO1SkJddjQlTNE6phOm/oonlwSd5oCE3dT0dlUhbOFLlM2IlYvBs+zaQvELLLS38
         3LVWXwnkdp6TqK0OPvZ+0WiZ3eFWpBzXW0sKlK0vVBa2OrNKZyW36bZfD7MLOyhsnadP
         qNwyS/6dEiQxoAQbRXpo0RNQ9L+fjFiqEy/EsX3AhOoDLuSGGzC+fxX/srhtDlSMryZP
         NDTYNVr5l2JHRYq8Rerm3aj+XdlBYSUXK6KMtjLZCA/SrsIJuAsr6qrqoSFX1H7pZfTV
         vhkv8MH/VAV0u7o36xOihkospfuFnbZxd2djc+nn+XeP4KmqYiNfYl+q4/+VL+E5WMhG
         XiPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075899; x=1798680699;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0/GM6ndOagr0ncw/0GwCgLfSxbb9AK2XinsIApxAYOQ=;
        b=laFJw0YeQrvKi1GsEbFuNlSxVs9eBSa/O8NfLtQ46NzAqokKSAyEExX5PhdCkYc+3T
         vqJkTP0bLX+TeaYBc9LB3O4R3IA1Q4kn5jBQmBVYRDb5m6XQOpG//QOaNmUVqeNr3rgf
         zCV3L6ncwHLIaVdLCqN1UBUBrefeeFOVydrycrV0N73Z7lf5MOuwQYZF0ue927HqglCB
         3W84ZfYITun0PRxdRjNuHPxccLSWpASzOGvP81n3wCvbOkjoKe8qLSW2VVmxUJpwilv3
         TloGfRhDcinKXigAlaJBDRC29xHtPfzKIxLp0ju4JPR68WGxlmE1Y+R4NNBaUPI/JrwQ
         +cUA==
X-Forwarded-Encrypted: i=1; AL+hErGM8JAiDbrKIUor+lPgme4p3OW8rOLy2uT1LbitaYpivLijiORqLH+T1+9/eHGRMiQzmKew9mY3U6bMlfviFg==@lists.infradead.org
X-Gm-Message-State: AB4q+uHoi87/8C/9lmJII0LiLlpaKRl5+YgP5fy6tuXCBf3YmhBq41TA
	8E/9fnuFqrNY7+6y68o6bJn7Z8PuWHZOZ2DTqZt5EjbM+PpGntOD1Vgi
X-Gm-Gg: AZFdTZc0dBd83FL2LO+QKI4QS/7gM/UyY4QWD9/xQy/V5UkxE9FMVMsaQ7UD2Lirl96
	YRrSYKbZDB8gpSIOaCEMigF/KdsB+V8ezbBvFmiGovdKFCo0OGK1wFBQhYWmA0m4g1B7TOzEr+J
	ThwiOs/P16gTMSXQg65mDQ9YL8L0bDWoiFReXvJhIQeEWC/HDAf1cotUKGbw/0Gm2ttVJ7sCeL2
	qlHzPy8zyKH6q/EKRRP1FC4WX189YXexSo9WlIizx90srQIN3zV7a0LnailLu9Hqj5c2S3Zc9Ot
	vypWR5WEZk+cTrrZlRDDPcsGeVCHy4ml+6z/Vn+wED4uvTAHWTiHvcDcmhqCweUOuzaFjx8jh6x
	OpB4S6Yd4AHp9HLWQQlwfvWcPeSOLuVytKK4khVqqiHzPYyjKheZuTWkl481MIqeMKJ3ZXPbQ1U
	7p46WRWbNYkqIP0BOo/oJXGpm+QB7+Xjlz2IpsxfhMVfVxaxfGh5QmpeILn99dFF/O6tpU6mNMc
	JplWXj7quXN6u7Zt7yTKhHKl0cI5nGiZlNZnyMvUXK40cvSEwlh7/UlyCaqDxabC19SrOfUC3vo
	E+VKvLi4vv33crWz9LNqWOomx30NRrYZdTVIlRbxMvHrwZs2Yi9rDKfFJULHXlzVTFHZ9jFwrkM
	1Y3ZCkJl9Rdo15Ddy7cFsYdW3V74SrjnCb233WAv95HMmJ7VvLJbjKQkX5oHtqPj78AFviGVPgP
	2H12oDxqGvVQ0y
X-Received: by 2002:a05:6830:264c:b0:866:6b2d:67a9 with SMTP id 46e09a7af769-86684080f2cmr6193235a34.28.1798075898967;
        Wed, 23 Dec 2026 17:31:38 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:38 -0800 (PST)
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
Subject: [PATCH 12/12] clocksource/drivers/arm_global_timer: Put the clock on init errors
Date: Thu, 24 Dec 2026 01:30:28 +0000
Message-ID: <20261224013057.3518964-26-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_173140_406910_BBDB89A8 
X-CRM114-Status: GOOD (  11.81  )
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

global_timer_of_register() disables the clock on errors but does not put
it, and when the clock cannot be enabled it is not put either.

Put it in both cases.

Fixes: c1b40e447af8 ("clocksource: arm_global_timer: Add ARM global timer support")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/arm_global_timer.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/clocksource/arm_global_timer.c b/drivers/clocksource/arm_global_timer.c
index 5e3d6bb7e437..18983f387ba9 100644
--- a/drivers/clocksource/arm_global_timer.c
+++ b/drivers/clocksource/arm_global_timer.c
@@ -404,7 +404,7 @@ static int __init global_timer_of_register(struct device_node *np)
 	if (!IS_ERR(gt_clk)) {
 		err = clk_prepare_enable(gt_clk);
 		if (err)
-			goto out_unmap;
+			goto out_put_clk;
 	} else {
 		pr_warn("global-timer: clk not found\n");
 		err = -EINVAL;
@@ -460,6 +460,8 @@ out_clk_nb:
 	clk_notifier_unregister(gt_clk, &gt_clk_rate_change_nb);
 out_clk:
 	clk_disable_unprepare(gt_clk);
+out_put_clk:
+	clk_put(gt_clk);
 out_unmap:
 	iounmap(gt_base);
 	WARN(err, "ARM Global timer register failed (%d)\n", err);
-- 
2.56.1


_______________________________________________
linux-snps-arc mailing list
linux-snps-arc@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-snps-arc
