; ============================================================================
; Function: sub_FFF1A1FC
; Address:  0xFFF1A1FC - 0xFFF1A238 (size=60 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF430AA (sub_FFF4309C) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF19FF7 (sub_FFF19FF7) [Code_Near_Call]
;   -> 0xFFF1A4C1 (sub_FFF1A4C1) [Code_Near_Call]
; ============================================================================

sub_FFF1A1FC:
  ; XREF IN: 0xFFF430AA(Code_Near_Call)
  FFF1A1FC  6040              sub     #4, sp
  FFF1A1FE  FB4214300000      mov.l   #byte_3014, r4  ; XREF OUT: 0x00003014:byte_3014
  FFF1A204  5845              movu.b  [r4], r5
  FFF1A206  6612              mov.l   #1, r2
  FFF1A208  C302              mov.b   r2, 4+var_4[sp]
  FFF1A20A  6105              cmp     #0, r5
  FFF1A20C  1D                bne.s   loc_FFF1A211  ; XREF OUT: 0xFFF1A211:loc_FFF1A211
  FFF1A20D  6602              mov.l   #0, r2
  FFF1A20F  C302              mov.b   r2, 4+var_4[sp]
loc_FFF1A211:
  ; XREF IN: 0xFFF1A20C(Code_Near_Jump)
  FFF1A211  FB12112E0000      mov.l   #byte_2E11, r1  ; XREF OUT: 0x00002E11:byte_2E11
  FFF1A217  39E0FD            bsr.w   sub_FFF19FF7  ; XREF OUT: 0xFFF19FF7:sub_FFF19FF7
  FFF1A21A  7FB8              clrpsw  i
loc_FFF1A21C:
  ; XREF IN: 0xFFF1A221(Code_Near_Jump)
  FFF1A21C  FD6A05            mvfc    psw, r5
  FFF1A21F  7D05              btst    #10h, r5
  FFF1A221  21FB              bne.b   loc_FFF1A21C  ; XREF OUT: 0xFFF1A21C:loc_FFF1A21C
  FFF1A223  6641              mov.l   #4, r1
  FFF1A225  399C02            bsr.w   sub_FFF1A4C1  ; XREF OUT: 0xFFF1A4C1:sub_FFF1A4C1
  FFF1A228  FB4214300000      mov.l   #byte_3014, r4  ; XREF OUT: 0x00003014:byte_3014
  FFF1A22E  5845              movu.b  [r4], r5
  FFF1A230  6215              add     #1, r5
  FFF1A232  C345              mov.b   r5, [r4]
  FFF1A234  7FA8              setpsw  i
  FFF1A236  6701              rtsd    #1
