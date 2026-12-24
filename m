Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0A09606A336
	for <linux-snps-arc@archiver.kernel.org>; Thu, 24 Dec 2026 01:32:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f4n6fgzi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HxrELNOD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NFnaDf/xpM0DLAVn28Un+yqzNBQyHjzt44VYBixICyQ=; b=f4n6fgzi3Wg9nCIsF9XfV1rWXC
	bX4A6Kd1Ya/MTKcQSYPFpw4jC4xpSNOmjPmEf+/s3vrxqyiqyPVYeTTI4kFjifKjggjmpkqLkTj9k
	PzitjQ6zV+4g2jmHRK/HpHlU2Ewy9Uot+6d/KGPeJgUSsjrtQ5G9LXRWbog7sIJn0zBnOd8UNV3AD
	LhNEvHGsS1dyAVPWCStksobkvTi+akkxyzQKEcMsj+4/KvaF1k5lVDF7bkTFVGI2OlaIVWv/UQaNK
	079tF8qFWhSGJ7GbkMi8f/JTIPNVPLzkXWaQ3sl4bI6yvSbcE2vWCPwgCIrhRwwjJHoZ9cIOsj54m
	dE5vCK+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXhK-0000000EIJk-1BMp;
	Thu, 24 Dec 2026 01:32:50 +0000
Received: from mail-ot1-x333.google.com ([2607:f8b0:4864:20::333])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXgA-0000000EHI5-1GDX
	for linux-snps-arc@lists.infradead.org;
	Thu, 24 Dec 2026 01:31:40 +0000
Received: by mail-ot1-x333.google.com with SMTP id 46e09a7af769-8654b652497so1500370a34.0
        for <linux-snps-arc@lists.infradead.org>; Wed, 23 Dec 2026 17:31:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075897; x=1798680697; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rQDJAnZSeUc8jNe8R5Tq/BLNJ/IFKJHIWELYMWADeQo=;
        b=HxrELNODsAWpTzXCVxHMo31aCUuRLWsMOCMEyPOoAvWl6Cf4xqqO/bg3iidYh+ts3Y
         /er1oYWZNhMp7KqKZmbrgnPibb5ku161FhPZi3WE+0CxQrdWQOQHPpjfQsJqwwxpmU6D
         5mht2OlRXE1uEzSXk5MuEkqep5gIwNkeG4nCZCjEYbO2BFvJECZLLCjBrSCf1KfLFI7r
         rXw8xae8UVrGlg930yT6KzyebeMK9sGPD9BZu+bi68jeXZUCEoTK2kyN+s97M0YeMIGd
         NkedYid0Qma/GoXgu+sfrYHSQtXkKQZE+BPzDXlFqSnYC9Q1DlF81uwQwxENao5dcLsz
         qEQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075897; x=1798680697;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rQDJAnZSeUc8jNe8R5Tq/BLNJ/IFKJHIWELYMWADeQo=;
        b=PLuEF9qQMg3OVJsJ2sWhyvhr9ZAt8LEHn0fYBf7czCvWCb/EmqmqEpWXXwxNx4+4Z+
         QW5YNJ2grui4PenZR8z2XkvPJ+A7TzWtpQ+2j/KEI7W/t06tDF3hw8cbx2Dl/yxNp06O
         7ekaM5sAJvAiKGGwx64KCRfuvB+m0gDSqVotI0Hg+FhqnSZDVFtfqFNJvihIu0r+pj3Q
         q8RMtbAnoCKebWq/kr7tM5FyQeRotRDDN5K9ogzeNJRiBC3d2njzn7OS/wP25gojTfvN
         5b0e2SmPKWRwnN89PvKYlK4ygXRZncaXsdHCPvBid2/wQ5qtFhM7Doe/9h/u73XKN3Qz
         PLdA==
X-Forwarded-Encrypted: i=1; AL+hErEu78+RPrgVXSXhEgbxdyn/iN/hr9WfECRa90P+7TQYjPKNUHTOz3FsPglYDdZnLshBtm4b5KWx06/p5zbhvA==@lists.infradead.org
X-Gm-Message-State: AB4q+uFTsKmelnGKY0P3v31FGIRSM7YUdXgh2u0GGhezUCAPR2sI9UTj
	vUzLUg4isvhtOWnMswuJkQrpcULRDXGuAAFnjnfBQakeOsWdWXv6Se7m
X-Gm-Gg: AZFdTZfthxVAwkRrkk3HwvxkA9bx4uTtwAWf3twEeU/2jSoG72xlRUkUnlLeD6nzTzo
	8/32Rk6EDE5eF4XESYgOYB3EIi0570A7dU4jGBLB1uWtTvxTC2kv11ly4lDmXOAfv7hyOg64/GJ
	xhPtomh7BkDecAeZ0/5sgbokQCqlwheOdivRlSGHmUa5GdcLCv4JjQ4+61eG3HCx9S6NYQq7b+H
	gOPUAM34j4JjcVeC20Pb1XB/Sio1fzWsLu/YvJYe+TeNU7vFgbutzw6CiiY6ibWzqvslGFnIYJ2
	tWeOWZiRahvMTufnH0toLOw/f44VY7QxxaQJzHK7q9H67UhEDJWQt8snnzzBiHXrhCT+t3vPmpP
	xlpVl9XZ+11Q0CvW9Vo/cC52gUPxlv/IhLAxo3jAlkJRvszd+dZoeF4nJzNQ8R0SktRBVUzC5wa
	rQbSo/dS9ZHKvoMjckdRq7buqMPeSfZ8rriLIWseD/sI1kf6npmSVIi4ZPQzLLm1I1rmNOCYUbi
	9PRTb4/m1V5VpOYmBOSt6PkUUUp+5ntYahrObvwKFdPlOYR4VDtslgPG2ASyYGUA1XVF+Y8LAX8
	N21jMLnu+iCHs1JQnWut+yfP74l74RpyR3F4AkAmVgdvtvU+ONHbbqoKGXYu78UfCK3+9IaInis
	9AY5wp4eN6kXKfkegbbAOhQsJWWUHKB2xReoi3caeOm2BGIvyGZjSa20t2cw43xHj3h+MxNDncd
	20mhfQ5VF0J4Jy
X-Received: by 2002:a05:6830:a19b:10b0:866:74b8:d47e with SMTP id 46e09a7af769-86684081264mr4592492a34.30.1798075897304;
        Wed, 23 Dec 2026 17:31:37 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:36 -0800 (PST)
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
Subject: [PATCH 11/12] clocksource/drivers/arc_timer: Put a clock that cannot be enabled
Date: Thu, 24 Dec 2026 01:30:27 +0000
Message-ID: <20261224013057.3518964-25-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224013057.3518964-14-oss.patchbox@gmail.com>
References: <20261224013057.3518964-14-oss.patchbox@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_173138_426970_B3351171 
X-CRM114-Status: UNSURE (   8.96  )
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

arc_get_timer_clk() gets the clock of the timer and returns without
putting it when it cannot be enabled.

Put it on this path.

Fixes: 77c8d0d6b3f4 ("ARC: clockevent: DT based probe")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/clocksource/arc_timer.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/clocksource/arc_timer.c b/drivers/clocksource/arc_timer.c
index cb18524cc13d..1f0e359f948a 100644
--- a/drivers/clocksource/arc_timer.c
+++ b/drivers/clocksource/arc_timer.c
@@ -43,6 +43,7 @@ static int noinline arc_get_timer_clk(struct device_node *node)
 	ret = clk_prepare_enable(clk);
 	if (ret) {
 		pr_err("Couldn't enable parent clk\n");
+		clk_put(clk);
 		return ret;
 	}
 
-- 
2.56.1


_______________________________________________
linux-snps-arc mailing list
linux-snps-arc@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-snps-arc
