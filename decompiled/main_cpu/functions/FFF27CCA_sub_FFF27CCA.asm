; ============================================================================
; Function: sub_FFF27CCA
; Address:  0xFFF27CCA - 0xFFF27D12 (size=72 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF27E1C (sub_FFF27D6B) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF1A9E2 (sub_FFF1A9E2) [Code_Near_Call]
;   -> 0xFFF25044 (sub_FFF25044) [Code_Near_Call]
;   -> 0xFFF1AB07 (sub_FFF1AB07) [Code_Near_Call]
; ============================================================================

sub_FFF27CCA:
  ; XREF IN: 0xFFF27E1C(Code_Near_Call)
  FFF27CCA  6E67              pushm   r6-r7
  FFF27CCC  6040              sub     #4, sp
  FFF27CCE  FB42F685F8FF      mov.l   #unk_FFF885F6, r4  ; XREF OUT: 0xFFF885F6:unk_FFF885F6
  FFF27CD4  5B25              movu.b  r2, r5
  FFF27CD6  FED542            movu.w  [r5, r4], r2
  FFF27CD9  EF16              mov.l   r1, r6
  FFF27CDB  EF01              mov.l   sp, r1
  FFF27CDD  EF37              mov.l   r3, r7
  FFF27CDF  05032DFF          bsr.a   sub_FFF1A9E2  ; XREF OUT: 0xFFF1A9E2:sub_FFF1A9E2
  FFF27CE3  6040              sub     #4, sp
  FFF27CE5  3C0206            mov.b   #6, 8+var_6[sp]
  FFF27CE8  F8090101          mov.w   #101h, 8+var_8[sp]
  FFF27CEC  710104            add     #8+var_4, sp, r1
  FFF27CEF  6634              mov.l   #3, r4
  FFF27CF1  6613              mov.l   #1, r3
  FFF27CF3  EF62              mov.l   r6, r2
  FFF27CF5  394FD3            bsr.w   sub_FFF25044  ; XREF OUT: 0xFFF25044:sub_FFF25044
  FFF27CF8  6240              add     #4, sp
  FFF27CFA  5B77              movu.b  r7, r7
  FFF27CFC  6107              cmp     #0, r7
  FFF27CFE  1C                bne.s   loc_FFF27D02  ; XREF OUT: 0xFFF27D02:loc_FFF27D02
  FFF27CFF  3C6317            mov.b   #17h, 3[r6]
loc_FFF27D02:
  ; XREF IN: 0xFFF27CFE(Code_Near_Jump)
  FFF27D02  FB22CFE8F9FF      mov.l   #aHz_0, r2; "Hz"  ; XREF OUT: 0xFFF9E8CF:aHz_0
  FFF27D08  716105            add     #5, r6, r1
  FFF27D0B  05FC2DFF          bsr.a   sub_FFF1AB07  ; XREF OUT: 0xFFF1AB07:sub_FFF1AB07
  FFF27D0F  3F6703            rtsd    #0Ch, r6-r7
