Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2997606A339
	for <linux-snps-arc@archiver.kernel.org>; Thu, 24 Dec 2026 01:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j7ZhYJf5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SQmT1xvw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=YLOmrJscTT3jj0Qm1ZUeu/oukQcrvx9vk+GGMGZL2vk=; b=j7ZhYJf5El3dkXZs8XJMRyY7Qf
	dsH/flqzGaCSy3imIJWujQGDfILXmkORJrOkmqroCz1/cXyJxLDdhXfIwH43/nh9dA6uqzeY+56Qs
	E/NigSX1rEb9C0Sqc5aJ5BWPj+XnZGCDHygCX21axwctoMGk9E39JJtYXAyqhEM7j+BPkpN6nE7ta
	Uz4XyGO6i+k8euOWRXgVMOeUcqrgXa3SLpK+dv+hrVcyR0WNJODxRD31qc9JkW4/ZFzlqSKJuj70o
	gpkTxnYI7TTfBlxZpCmU7fbT8Wq4xjOUv51IeuCiXRxSJ/WXBvZbBpGnsEXt3lU90eXlcVzCkpnKt
	qobpmfQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXfn-0000000EGwF-4B2O;
	Thu, 24 Dec 2026 01:31:16 +0000
Received: from mail-ot1-x32a.google.com ([2607:f8b0:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgXfk-0000000EGv6-3HVr
	for linux-snps-arc@lists.infradead.org;
	Thu, 24 Dec 2026 01:31:14 +0000
Received: by mail-ot1-x32a.google.com with SMTP id 46e09a7af769-86288992de5so1794761a34.1
        for <linux-snps-arc@lists.infradead.org>; Wed, 23 Dec 2026 17:31:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075871; x=1798680671; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dd2GfcY7tv2wy55xMbmLfU7HC9QxPvo0aC2BazPgSf0=;
        b=SQmT1xvwvbWZhVUyGCZW5nneLM78b52Oq132lrGjLu0LH9aX6dR5AmUDI9Nm3tuSg+
         R3fK6Q7k1G5bisFz4m+fWb1d6D/MuCARxdSCQv8sUR+YBPJ8zL97i55itua6Mne0Ylpo
         ThdDX47VW2rGBWyScIR6G+3ZYwG2ly+rCzCoktvewUEGegGm/We+7D4XwTRPG5pt+TrS
         i8jGKHXYdCxhKQeoWnvXFaWQen5vdT5/TGnzU6XLEOiXFlbLF+0X23A0C1N4St5trq4C
         bSnXxJDUN52RWdcBfNlu1Bf2u9BHwbyqPTcavPCZCbc0JhCd9QD3q6uDw2Ub2XM4Tihj
         DhLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075871; x=1798680671;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dd2GfcY7tv2wy55xMbmLfU7HC9QxPvo0aC2BazPgSf0=;
        b=HKwnzjvyjZwgsCFTofGyKMAY5lmN41OU9aX2kV8xQsxMsZmW/3Oz8XfkUdKB/nNdPV
         tovw9itHZ/aFspJEQlIN4ncmSUhRQJrn5SZhx5h8KJODUwqRM6JopcPkZopZgrC2dc0c
         7wO4lqp1JnLcvsXyXOOo4Q8jSWICsW90P7h/VqxadMPZcpihLPSq4vGlubPls6edho21
         FGuTEb+o4SnfkZRblgTtVFVCCVFyW92/Bh6za9pRv8h4j2OyVS+waLXR2XuaOpEdqRdZ
         2NxmBeq10Cww/vZhSqBKnm0XTaD2nRESa340M/E6WWOukzo9s0YmPzOl6wl1uVC93hyX
         P3xQ==
X-Forwarded-Encrypted: i=1; AL+hErGPa0u/7hicgaKYuw/IZEOHnuWk5dt6mFdVhyA7usPjwM37Uzd6Jjs6YKe9LW7xFQcHQ2kIk4oFeaSTjNcbkw==@lists.infradead.org
X-Gm-Message-State: AB4q+uEbib+wPwyaG+XK23l6eBZqc57A6okm8lmQXvJkNqObB/Bhkcd9
	UyLJsrG8gv7wAqP0gyM75UD9swDtHC9+jnM75kSh689bAu30zOB5PIH/
X-Gm-Gg: AZFdTZcKxhWRGiUk3ScrWMEb8ziN4cOLdeNWCk/fJCE1gnSVyNQWywXfGOdcGKimHVt
	zJKf3/8lomnNzEqhj7S3h/UIsNH7pk5cGDNH2onw9q3yjQffpuijOwtihEfueyu5P50+PKlgB3l
	TQbnIq/FYSG9tXOYXvrur2WNIIdLn1iUmJ83nrxkGexJkPXX6Pe/I6DBQ2+THgTzn2CacanQaBa
	QpZo5eoc/nsQdLCz5j3FKGpbyNhRjhPNOnaPjHP4OOZug4+Pq4vmOUk68q3oj/EY82kTdLOhUNz
	eOtFKbxI+bYrAs0kCV2uOtsrYxwmb+TC9h0AwEims7HoodXhY0pBbQVmqzehhHsrYr3GoHXdGlP
	cF4IK2zusOPVc0u6K+B9f2w7TOzqBSzREa9LnzrI+dwvHh1GJBAOg44YZbjxqpwTd/eSttp/b8f
	fMKpqxsCAxwFNze2OBCccC44atVTWyiQzyktwhFixAMcc+HKw6YN52rK4nGXUcqYgO3tWRKnPF9
	fb+v+kYKm5rVws1tLuFPXTb3dY4yvdC9P3f3l53tCGYHD/v11fvgYZKCXBbA8LjEu+Z5Lp7F12m
	R5w673cCZZmeAVVg4L3z5V/ockwEc1IKhw1DwJYl54VlCmqVXbeOx0fKog28RPTHIHNmopvKjcZ
	xd40C/QVswo0qKsscq/QnlJeqvpTjSwoH2wFB24Tb3QTkgKp21V4D/GjWakO4qG464DAoqoolqi
	fB+CpZU/bvWOAN
X-Received: by 2002:a05:6830:4414:b0:866:1c56:2e3b with SMTP id 46e09a7af769-8667b3eff94mr6333829a34.17.1798075871514;
        Wed, 23 Dec 2026 17:31:11 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866802b66b6sm6477851a34.16.2026.12.23.17.31.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:10 -0800 (PST)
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
Subject: [PATCH 00/12] clocksource/drivers: Release clocks and mappings on init errors
Date: Thu, 24 Dec 2026 01:30:16 +0000
Message-ID: <20261224013057.3518964-14-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_173112_861249_09CE4428 
X-CRM114-Status: GOOD (  10.13  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Several timer drivers return from their init function without releasing
a clock or a mapping that they got before.

The first three patches fix leaks that happen on every boot: the tick
clock of the Exynos MCT and the unused third timer of Integrator/CP and
Integrator/AP. The others are about the error paths. The boards have
other timers and go on booting there, with the clock left enabled or
referenced.

The patches do not depend on each other.

An LLM helped write this letter and the reproduction tests, and run
the tests.

All patches except the one for arc_timer were tested on next-20261221,
on the QEMU arm "virt" machine with test-only device tree nodes whose
registers are plain RAM, and exynos_mct on QEMU's smdkc210 board.
Before, clk_summary in debugfs still lists the consumer handle, or
/proc/vmallocinfo the mapping, after boot; with the patches they are
gone. For the error paths a test-only kprobe or an incomplete node makes
the init function fail. arc_timer is compile-tested only. Nothing was
tested on real hardware.

Yuho Choi (12):
  clocksource/drivers/exynos_mct: Put the tick clock after reading its
    rate
  clocksource/drivers/timer-sp804: Release the clocks of unused timers
  clocksource/drivers/integrator-ap: Put the clock of the unused timer
  clocksource/drivers/imx-tpm: Release the clock when timer_of_init()
    fails
  clocksource/drivers/orion: Put the clock on init errors
  clocksource/drivers/pistachio: Put the clocks on init errors
  clocksource/drivers/qcom: Unmap the event registers on errors as well
  clocksource/drivers/rockchip: Put the clocks on init errors
  clocksource/drivers/timer-ti-32k: Put a clock that cannot be enabled
  clocksource/drivers/timer-ti-dm: Release the systimer clocks on errors
  clocksource/drivers/arc_timer: Put a clock that cannot be enabled
  clocksource/drivers/arm_global_timer: Put the clock on init errors

 drivers/clocksource/arc_timer.c            |  1 +
 drivers/clocksource/arm_global_timer.c     |  4 +++-
 drivers/clocksource/exynos_mct.c           |  1 +
 drivers/clocksource/timer-imx-tpm.c        |  5 ++++-
 drivers/clocksource/timer-integrator-ap.c  |  1 +
 drivers/clocksource/timer-orion.c          |  4 +++-
 drivers/clocksource/timer-pistachio.c      | 16 ++++++++++++----
 drivers/clocksource/timer-qcom.c           | 15 +++++++++++----
 drivers/clocksource/timer-rockchip.c       | 10 ++++++++--
 drivers/clocksource/timer-sp804.c          | 15 +++++++++++----
 drivers/clocksource/timer-ti-32k.c         |  1 +
 drivers/clocksource/timer-ti-dm-systimer.c | 15 ++++++++++++---
 12 files changed, 68 insertions(+), 20 deletions(-)


base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
-- 
2.56.1


_______________________________________________
linux-snps-arc mailing list
linux-snps-arc@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-snps-arc
