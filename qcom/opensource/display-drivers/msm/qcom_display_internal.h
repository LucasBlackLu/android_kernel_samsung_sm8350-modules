/* SPDX-License-Identifier: GPL-2.0-only */
/*
 * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
 */

#ifndef __QCOM_DISPLAY_INTERNAL_H__
#define __QCOM_DISPLAY_INTERNAL_H__

#include <linux/iommu.h>
#include <linux/dma-buf.h>
#include <linux/qcom-iommu-util.h>
#include <linux/qtee_shmbridge.h>
#include <linux/soc/qcom/llcc-qcom.h>
#include <linux/soc/qcom/msm_mmrm.h>

#define MMRM_CLK_CLIENT_NAME_SIZE  128
#define MMRM_CLIENT_DATA_FLAG_RESERVE_ONLY  0x0001
#define DMA_ATTR_QTI_SMMU_PROXY_MAP	(1UL << 18)

struct altmode_client;

/**
 * Enum describing the various staling modes available for clients to use.
 */
enum llcc_staling_mode {
	LLCC_STALING_MODE_CAPACITY, /* Default option on reset */
	LLCC_STALING_MODE_NOTIFY,
	LLCC_STALING_MODE_MAX
};

enum llcc_staling_notify_op {
	LLCC_NOTIFY_STALING_WRITEBACK,
	LLCC_NOTIFY_STALING_NO_WRITEBACK,
	LLCC_NOTIFY_STALING_OPS_MAX
};

struct llcc_staling_mode_params {
	enum llcc_staling_mode staling_mode;
	union {
		/* STALING_MODE_CAPACITY needs no params */
		struct staling_mode_notify_params {
			u8 staling_distance;
			enum llcc_staling_notify_op op;
		} notify_params;
	};
};

static inline int llcc_configure_staling_mode(struct llcc_slice_desc *desc,
			struct llcc_staling_mode_params *p)
{
	return -EINVAL;
}

static inline int llcc_notif_staling_inc_counter(struct llcc_slice_desc *desc)
{
	return -EINVAL;
}

#endif
