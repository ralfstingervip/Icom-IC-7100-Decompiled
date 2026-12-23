; ============================================================================
; Function: isr_vec_127
; Address:  0xFFF4077E - 0xFFF407CA (size=76 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF001FC (non-func) [Code_Near_Jump]
; Callees (3):
;   -> 0xFFF03154 (sub_FFF03154) [Code_Near_Call]
;   -> 0xFFF40B62 (sub_FFF40B62) [Code_Near_Call]
;   -> 0xFFF0314C (sub_FFF0314C) [Code_Near_Jump]
; ============================================================================

isr_vec_127:
  ; XREF IN: 0xFFF001FC(Code_Near_Jump)
  FFF4077E  6E67              pushm   r6-r7
  FFF40780  FB4E007008        mov.l   #ICU_IR_BASE, r4  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF40785  5E45AC08          movu.w  1158h[r4], r5
  FFF40789  FB7226370000      mov.l   #byte_3726, r7  ; XREF OUT: 0x00003726:byte_3726
  FFF4078F  06C875            add     [r7].uw, r5
  FFF40792  FB6E808008        mov.l   #byte_88080, r6  ; XREF OUT: 0x00088080:byte_88080
  FFF40797  DB45AC08          mov.w   r5, 1158h[r4]
  FFF4079B  F1487F            bclr    #0, 7Fh[r4].b
  FFF4079E  05B629FC          bsr.a   sub_FFF03154  ; XREF OUT: 0xFFF03154:sub_FFF03154
  FFF407A2  F16510            bset    #5, 10h[r6].b
  FFF407A5  B0F5              movu.b  2[r7], r5
  FFF407A7  CF51              mov.b   r5, r1
  FFF407A9  711180            add     #-80h, r1, r1
  FFF407AC  CF11              mov.b   r1, r1
  FFF407AE  750180            cmp     #-80h, r1
  FFF407B1  1C                bne.s   loc_FFF407B5  ; XREF OUT: 0xFFF407B5:loc_FFF407B5
  FFF407B2  FB1681            mov.l   #-7Fh, r1
loc_FFF407B5:
  ; XREF IN: 0xFFF407B1(Code_Near_Jump)
  FFF407B5  05AD0300          bsr.a   sub_FFF40B62  ; XREF OUT: 0xFFF40B62:sub_FFF40B62
loc_FFF407B9:
  ; XREF IN: 0xFFF407BC(Code_Near_Jump)
  FFF407B9  F56510            btst    #5, 10h[r6].b
  FFF407BC  21FD              bne.b   loc_FFF407B9  ; XREF OUT: 0xFFF407B9:loc_FFF407B9
  FFF407BE  5C65              movu.w  [r6], r5
  FFF407C0  6A25              shar    #2, r5
  FFF407C2  80F5              mov.b   r5, 2[r7]
  FFF407C4  6F67              popm    r6-r7
  FFF407C6  048629FC          bra.a   sub_FFF0314C  ; XREF OUT: 0xFFF0314C:sub_FFF0314C
