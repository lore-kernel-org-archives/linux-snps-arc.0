Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A62C4606A68C
	for <linux-snps-arc@archiver.kernel.org>; Thu, 24 Dec 2026 01:32:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V+BnuA9J;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LcISEKDN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PhlQHNN5du4gCSklezzTv8ltY1LJ2pjI44nNMZdqqgs=; b=V+BnuA9JnLRzZwfKvBXxTbEl69
	z0WUA4UgL8wGgxqreQlTYzKmOLJv/mIXaJbX8i4SLbxRSgBPvyOSt7XjVeYrzmwzKxUE59+hiR0+7
	BSNc468i0/OiDEi1MbbPNR4TJVst4+NNTXA1gELHLtG4JjuokPBiEJQTEEFhYVNSAjE4ICx6VJ0Y0
	8EsQXq2LIxNuXSe7XuEhN9VM2Y2/yICVEdO58zRbINnEgh+tPVOiftm0wswWcp5BLqcPiovudHOI4
	+OqgSLuRs47tnFPu8It7yUVeaN+e/cTy11TQXBxdUGTLdL0qIEt9kHZYbaEdaluJPRT0zsvoV2U17
	idFHf6fg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXgq-0000000EHpm-3WvG;
	Thu, 24 Dec 2026 01:32:20 +0000
Received: from mail-oo1-xc2f.google.com ([2607:f8b0:4864:20::c2f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXg6-0000000EHEq-2TCq
	for linux-snps-arc@lists.infradead.org;
	Thu, 24 Dec 2026 01:31:39 +0000
Received: by mail-oo1-xc2f.google.com with SMTP id 006d021491bc7-70bf1671c21so1503956eaf.1
        for <linux-snps-arc@lists.infradead.org>; Wed, 23 Dec 2026 17:31:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075893; x=1798680693; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9g9HrdPo3+dgMx7O3Dyuv+a4ujcoxAOYfH5L/0rlULo=;
        b=LcISEKDNU5cf2Ij13Tk5g/RgNLvcuemcauB8Qxv+2OMjzXxrX1m+67gToF1Bsy9VhL
         XK4JM/jZk7G2UKqA2XHLAkZyqz7r+0PBvCjuBuhvzTUW+sn7P+etOtrisf4FeSQt9SIg
         1YPmW4xriwS71IXE+Fd765CoZyub4cj/v3ttgtlInpRMBYZtcv1dNWsbCJMQeoD3hSVE
         wGjifo6jmTWuig+/kImTa+ATesNvPbutoGzL71OtYNQFfgvQAnefcyK6XBLyUTH3YcVL
         UO7chy3phTUW7tX160VyeWGL/34+kklVOMPZxAqXqfttP9IWaC76MD1ZW3Zm7HZ39zPu
         PbWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075893; x=1798680693;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9g9HrdPo3+dgMx7O3Dyuv+a4ujcoxAOYfH5L/0rlULo=;
        b=ChP95BAxDvFrSGLarR5F3pWOPJhppyaFYrALeliUQZWZTFJUVJUMkT5zTf/binoL3Z
         aQz2PJU2UyY//BgtKG8YD2Flb3EbqOaMHZcWCxqHeULB/HArJE00IKWU9woewFkd4l8A
         48YVzL58A7R8z8MHs0hgkerYvBqBDb90Q35uEbA3cRfJm6w8zhULUdVX3REVdwV3qpUR
         hZHduBn0eSZenfa0qinCDrZoGsMOCM/WRIzqprpZ4x2to40x8ucw/9C3hwyOU2YldK7t
         YfbZL+TGXugJAO6Q4Ph9vO0fOUZMV8ljyhAPeR4rouiZMdoeBhhRzyaM01S9pUDZIJky
         H3dw==
X-Forwarded-Encrypted: i=1; AL+hErGVUPWprw4WFy17ERhGPkPuVYJYkfG3URVurTeqZS3gw2m6Lb4U7QycVnVnqGfelneI77kGIRRfIGenqOqekg==@lists.infradead.org
X-Gm-Message-State: AB4q+uFHQuYihbg4Eq+EwqMsf75IUkcNHmmni8RqBFIpFxPK3Jp1N1N0
	LOVJOTKoI5vwlJxr1t/YzlJqEk4M7foHUdziAyvra2pbxv5e131KI/bm
X-Gm-Gg: AZFdTZc+iVkQ8X1fsmNfiqozbQNKfbufIhwkdZHgCbnl4eXBxMvayij4MxC/bp815dv
	gUFBpbipJS003R97bFpOBTL4BXY5d8AO2T54C6EIOj2Vhr39IJwQWuKLrGfaZTJYrTuN00+G4ED
	XuyP96s9WDJ7h7yBXUkEuyOTvxIk4Y0UX/48Y9EUI0Yx6fissa4/2jmFcvLzDh2iu9oAVwFD2wJ
	M4ZZPdVOWOD44nBsL7Dsz8cW2KlhCzKZcwzoasNL19pgjRWvRhYf7NPhvkQvtBBqXZhe3evAUA/
	TNdndRyjiTLtiK4+nIXyCkIQpNYm01+sv02Srqdjv2FiiKzf2JERDCecW8YhH3VlsH1YYwgG2sT
	P9hIMxGCngK+PitU+pmoltKLDwu1/E3PnV4QDWFZQZgoIyl+Ui5jsKCSQL8/6vYQRQexKkZvc2R
	BzFyg/1o5UhAKnW+RCoxS9FzxOks9I9CVETOQnc/Cz02bjRdJ9VaCakdyhKHlMBnZPjod+UHN5f
	wjhcRzomAMNk2KwRPvb8sKZXCumDD3IO/2V2pc3kYK0ppjz1j1XPpww4Cbt6kakJk2gQ4pA1fl8
	I2IUidHNVjsIB+77zEzBpBMKDAHjgrrwTBjZUsyyuu1Dmudhi7c3VPzjlFkxtmB+7rAccgTDDhJ
	2VUIMtwuOAz0ytxdbjSptaT2xl1AxOZ0ASfSQ+oSQuLbJZi/g36uxOZJzvTxjFCKQQNQ6abjA51
	g4+e1p0n53qOqh
X-Received: by 2002:a05:6820:1502:b0:71d:a81d:7d63 with SMTP id 006d021491bc7-73ab49890d4mr5792205eaf.0.1798075893501;
        Wed, 23 Dec 2026 17:31:33 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:32 -0800 (PST)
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
Subject: [PATCH 09/12] clocksource/drivers/timer-ti-32k: Put a clock that cannot be enabled
Date: Thu, 24 Dec 2026 01:30:25 +0000
Message-ID: <20261224013057.3518964-23-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_173136_112737_FFCA9285 
X-CRM114-Status: UNSURE (   9.18  )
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

ti_32k_timer_enable_clock() gets a clock and enables it for good. When
enabling fails, it returns without putting the clock.

Put it on this path.

Fixes: 46b30515f97e ("clocksource/drivers/timer-ti-32k: Add support for initializing directly")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/timer-ti-32k.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clocksource/timer-ti-32k.c b/drivers/clocksource/timer-ti-32k.c
index a86529a70737..115e6d27bc45 100644
--- a/drivers/clocksource/timer-ti-32k.c
+++ b/drivers/clocksource/timer-ti-32k.c
@@ -98,6 +98,7 @@ static void __init ti_32k_timer_enable_clock(struct device_node *np,
 	if (error) {
 		pr_warn("%s: could not enable %s: %i\n",
 			__func__, name, error);
+		clk_put(clock);
 		return;
 	}
 }
-- 
2.56.1


_______________________________________________
linux-snps-arc mailing list
linux-snps-arc@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-snps-arc
