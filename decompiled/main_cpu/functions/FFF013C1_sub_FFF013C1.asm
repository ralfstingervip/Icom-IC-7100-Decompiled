; ============================================================================
; Function: sub_FFF013C1
; Address:  0xFFF013C1 - 0xFFF0143F (size=126 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF010D6 (sub_FFF0107E) [Code_Near_Jump]
; Callees (5):
;   -> 0xFFF00A10 (sub_FFF00A10) [Code_Near_Call]
;   -> 0xFFF016DC (sub_FFF016DC) [Code_Near_Call]
;   -> 0xFFF016B8 (sub_FFF016B8) [Code_Near_Call]
;   -> 0xFFF008E1 (sub_FFF008E1) [Code_Near_Call]
;   -> 0xFFF009CB (sub_FFF0097A) [Code_Near_Jump]
; ============================================================================

sub_FFF013C1:
  ; XREF IN: 0xFFF010D6(Code_Near_Jump)
  FFF013C1  7EA6              push.l  r6
  FFF013C3  6E89              pushm   r8-r9
  FFF013C5  FB52B0350100      mov.l   #byte_135B0, r5  ; XREF OUT: 0x000135B0:byte_135B0
  FFF013CB  5854              movu.b  [r5], r4
  FFF013CD  FB32D3350100      mov.l   #byte_135D3, r3  ; XREF OUT: 0x000135D3:byte_135D3
  FFF013D3  5B11              movu.b  r1, r1
  FFF013D5  FEC135            movu.b  [r1, r3], r5
  FFF013D8  7149FF            add     #-1, r4, r9
  FFF013DB  5B99              movu.b  r9, r9
  FFF013DD  7C05              btst    #0, r5
  FFF013DF  204C              beq.b   loc_FFF0142B  ; XREF OUT: 0xFFF0142B:loc_FFF0142B
  FFF013E1  FB326A17F0FF      mov.l   #unk_FFF0176A, r3  ; XREF OUT: 0xFFF0176A:unk_FFF0176A
  FFF013E7  4434              cmp     [r3], r4
  FFF013E9  2A42              bgt.b   loc_FFF0142B  ; XREF OUT: 0xFFF0142B:loc_FFF0142B
  FFF013EB  FB82B0340100      mov.l   #byte_134B0, r8  ; XREF OUT: 0x000134B0:byte_134B0
  FFF013F1  EF81              mov.l   r8, r1
  FFF013F3  051DF6FF          bsr.a   sub_FFF00A10  ; XREF OUT: 0xFFF00A10:sub_FFF00A10
  FFF013F7  EF1F              mov.l   r1, r15
  FFF013F9  7551FF            cmp     #-1, r1
  FFF013FC  202F              beq.b   loc_FFF0142B  ; XREF OUT: 0xFFF0142B:loc_FFF0142B
  FFF013FE  7546FF            mov.l   #-1, r6
  FFF01401  EFF4              mov.l   r15, r4
loc_FFF01403:
  ; XREF IN: 0xFFF0141B(Code_Near_Jump)
  FFF01403  4749              cmp     r4, r9
  FFF01405  2B10              ble.b   loc_FFF01415  ; XREF OUT: 0xFFF01415:loc_FFF01415
  FFF01407  EFF2              mov.l   r15, r2
  FFF01409  EF81              mov.l   r8, r1
  FFF0140B  EFF6              mov.l   r15, r6
  FFF0140D  05CF0200          bsr.a   sub_FFF016DC  ; XREF OUT: 0xFFF016DC:sub_FFF016DC
  FFF01411  EF1F              mov.l   r1, r15
  FFF01413  EF14              mov.l   r1, r4
loc_FFF01415:
  ; XREF IN: 0xFFF01405(Code_Near_Jump)
  FFF01415  7551FF            cmp     #-1, r1
  FFF01418  15                beq.s   loc_FFF0141D  ; XREF OUT: 0xFFF0141D:loc_FFF0141D
  FFF01419  4749              cmp     r4, r9
  FFF0141B  2AE8              bgt.b   loc_FFF01403  ; XREF OUT: 0xFFF01403:loc_FFF01403
loc_FFF0141D:
  ; XREF IN: 0xFFF01418(Code_Near_Jump)
  FFF0141D  EF81              mov.l   r8, r1
  FFF0141F  EF92              mov.l   r9, r2
  FFF01421  EFF4              mov.l   r15, r4
  FFF01423  5B63              movu.b  r6, r3
  FFF01425  05930200          bsr.a   sub_FFF016B8  ; XREF OUT: 0xFFF016B8:sub_FFF016B8
  FFF01429  2E0E              bra.b   loc_FFF01437  ; XREF OUT: 0xFFF01437:loc_FFF01437
loc_FFF0142B:
  ; XREF IN: 0xFFF013DF(Code_Near_Jump), 0xFFF013E9(Code_Near_Jump), 0xFFF013FC(Code_Near_Jump)
  FFF0142B  FB12B0340100      mov.l   #byte_134B0, r1  ; XREF OUT: 0x000134B0:byte_134B0
  FFF01431  EF92              mov.l   r9, r2
  FFF01433  05AEF4FF          bsr.a   sub_FFF008E1  ; XREF OUT: 0xFFF008E1:sub_FFF008E1
loc_FFF01437:
  ; XREF IN: 0xFFF01429(Code_Near_Jump)
  FFF01437  6F89              popm    r8-r9
  FFF01439  7EB6              pop     r6
  FFF0143B  0490F5FF          bra.a   loc_FFF009CB  ; XREF OUT: 0xFFF009CB:loc_FFF009CB
