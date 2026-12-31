local minetest = minetest
local pride_flags = rawget(_G, "pride_flags")
local add_flag = pride_flags and pride_flags.add_flag

local MOD_NAME = minetest.get_current_modname()

local FLAG_NAMES = {
	"cnt_ac", "cnt_ad", "cnt_ae", "cnt_af", "cnt_ag", "cnt_ai",
	"cnt_al", "cnt_am", "cnt_ao", "cnt_aq", "cnt_ar", "cnt_as",
	"cnt_at", "cnt_au", "cnt_aw", "cnt_ax", "cnt_az", "cnt_ba",
	"cnt_bb", "cnt_bd", "cnt_be", "cnt_bf", "cnt_bg", "cnt_bh",
	"cnt_bi", "cnt_bj", "cnt_bl", "cnt_bm", "cnt_bn", "cnt_bo",
	"cnt_bq", "cnt_br", "cnt_bs", "cnt_bt", "cnt_bv", "cnt_bw",
	"cnt_by", "cnt_bz", "cnt_ca", "cnt_cc", "cnt_cd", "cnt_cefta",
	"cnt_cf", "cnt_cg", "cnt_ch", "cnt_ci", "cnt_ck", "cnt_cl",
	"cnt_cm", "cnt_cn", "cnt_co", "cnt_cp", "cnt_cr", "cnt_cu",
	"cnt_cv", "cnt_cw", "cnt_cx", "cnt_cy", "cnt_cz", "cnt_de",
	"cnt_dg", "cnt_dj", "cnt_dk", "cnt_dm", "cnt_do", "cnt_dz",
	"cnt_ea", "cnt_ec", "cnt_ee", "cnt_eg", "cnt_eh", "cnt_er",
	"cnt_es", "cnt_es-ct", "cnt_es-ga", "cnt_et", "cnt_eu", "cnt_fi",
	"cnt_fj", "cnt_fk", "cnt_fm", "cnt_fo", "cnt_fr", "cnt_ga",
	"cnt_gb", "cnt_gb-eng", "cnt_gb-nir", "cnt_gb-sct", "cnt_gb-wls", "cnt_gd",
	"cnt_ge", "cnt_gf", "cnt_gg", "cnt_gh", "cnt_gi", "cnt_gl",
	"cnt_gm", "cnt_gn", "cnt_gp", "cnt_gq", "cnt_gr", "cnt_gs",
	"cnt_gt", "cnt_gu", "cnt_gw", "cnt_gy", "cnt_hk", "cnt_hm",
	"cnt_hn", "cnt_hr", "cnt_ht", "cnt_hu", "cnt_ic", "cnt_id",
	"cnt_ie", "cnt_il", "cnt_im", "cnt_in", "cnt_io", "cnt_iq",
	"cnt_ir", "cnt_is", "cnt_it", "cnt_je", "cnt_jm", "cnt_jo",
	"cnt_jp", "cnt_ke", "cnt_kg", "cnt_kh", "cnt_ki", "cnt_km",
	"cnt_kn", "cnt_kp", "cnt_kr", "cnt_kw", "cnt_ky", "cnt_kz",
	"cnt_la", "cnt_lb", "cnt_lc", "cnt_li", "cnt_lk", "cnt_lr",
	"cnt_ls", "cnt_lt", "cnt_lu", "cnt_lv", "cnt_ly", "cnt_ma",
	"cnt_mc", "cnt_md", "cnt_me", "cnt_mf", "cnt_mg", "cnt_mh",
	"cnt_mk", "cnt_ml", "cnt_mm", "cnt_mn", "cnt_mo", "cnt_mp",
	"cnt_mq", "cnt_mr", "cnt_ms", "cnt_mt", "cnt_mu", "cnt_mv",
	"cnt_mw", "cnt_mx", "cnt_my", "cnt_mz", "cnt_na", "cnt_nc",
	"cnt_ne", "cnt_nf", "cnt_ng", "cnt_ni", "cnt_nl", "cnt_no",
	"cnt_np", "cnt_nr", "cnt_nu", "cnt_nz", "cnt_om", "cnt_pa",
	"cnt_pe", "cnt_pf", "cnt_pg", "cnt_ph", "cnt_pk", "cnt_pl",
	"cnt_pm", "cnt_pn", "cnt_pr", "cnt_ps", "cnt_pt", "cnt_pw",
	"cnt_py", "cnt_qa", "cnt_re", "cnt_ro", "cnt_rs", "cnt_ru",
	"cnt_rw", "cnt_sa", "cnt_sb", "cnt_sc", "cnt_sd", "cnt_se",
	"cnt_sg", "cnt_sh", "cnt_si", "cnt_sj", "cnt_sk", "cnt_sl",
	"cnt_sm", "cnt_sn", "cnt_so", "cnt_sr", "cnt_ss", "cnt_st",
	"cnt_sv", "cnt_sx", "cnt_sy", "cnt_sz", "cnt_ta", "cnt_tc",
	"cnt_td", "cnt_tf", "cnt_tg", "cnt_th", "cnt_tj", "cnt_tk",
	"cnt_tl", "cnt_tm", "cnt_tn", "cnt_to", "cnt_tr", "cnt_tt",
	"cnt_tv", "cnt_tw", "cnt_tz", "cnt_ua", "cnt_ug", "cnt_um",
	"cnt_un", "cnt_us", "cnt_uy", "cnt_uz", "cnt_va", "cnt_vc",
	"cnt_ve", "cnt_vg", "cnt_vi", "cnt_vn", "cnt_vu", "cnt_wf",
	"cnt_ws", "cnt_xk", "cnt_xx", "cnt_ye", "cnt_yt", "cnt_za",
	"cnt_zm", "cnt_zw",
}

local function add_all_flags()
  if not add_flag then
    return
  end
  for _, name in ipairs(FLAG_NAMES) do
    pcall(add_flag, name)
  end
end

local ok, err = pcall(add_all_flags)
if not ok then
  print(MOD_NAME, "add_flag error:", tostring(err))
end

print(MOD_NAME, "DONE")
