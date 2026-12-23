; ============================================================================
; Function: sub_FFF2B0FD
; Address:  0xFFF2B0FD - 0xFFF2B186 (size=137 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF1F788 (sub_FFF1F761) [Code_Near_Call]
;   <- 0xFFF1F7D8 (sub_FFF1F7F5) [Code_Near_Call]
;   <- 0xFFF2B191 (sub_FFF2B186) [Code_Near_Jump]
;   <- 0xFFF3B0CD (sub_FFF3B0A1) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF2B285 (sub_FFF2B285) [Code_Near_Call]
;   -> 0xFFF175AE (sub_FFF175AE) [Code_Near_Call]
; ============================================================================

sub_FFF2B0FD:
  ; XREF IN: 0xFFF1F788(Code_Near_Call), 0xFFF1F7D8(Code_Near_Call), 0xFFF2B191(Code_Near_Jump), 0xFFF3B0CD(Code_Near_Call)
  FFF2B0FD  6E68              pushm   r6-r8
  FFF2B0FF  6080              sub     #8, sp
  FFF2B101  5B17              movu.b  r1, r7
  FFF2B103  5B26              movu.b  r2, r6
  FFF2B105  6608              mov.l   #0, r8
  FFF2B107  EF71              mov.l   r7, r1
  FFF2B109  EF62              mov.l   r6, r2
  FFF2B10B  397A01            bsr.w   sub_FFF2B285  ; XREF OUT: 0xFFF2B285:sub_FFF2B285
  FFF2B10E  718501            add     #1, r8, r5
  FFF2B111  4385              sub     r8, r5
  FFF2B113  FB2254080000      mov.l   #byte_854, r2  ; XREF OUT: 0x00000854:byte_854
  FFF2B119  4B51              add     r5, r1
  FFF2B11B  6643              mov.l   #4, r3
  FFF2B11D  0591C4FE          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF2B121  EF71              mov.l   r7, r1
  FFF2B123  EF62              mov.l   r6, r2
  FFF2B125  396001            bsr.w   sub_FFF2B285  ; XREF OUT: 0xFFF2B285:sub_FFF2B285
  FFF2B128  718505            add     #5, r8, r5
  FFF2B12B  4385              sub     r8, r5
  FFF2B12D  EF02              mov.l   sp, r2
  FFF2B12F  4B51              add     r5, r1
  FFF2B131  6613              mov.l   #1, r3
  FFF2B133  057BC4FE          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF2B137  5805              movu.b  8+var_8[sp], r5
  FFF2B139  FB4254080000      mov.l   #byte_854, r4  ; XREF OUT: 0x00000854:byte_854
  FFF2B13F  64F5              and     #0Fh, r5
  FFF2B141  8145              mov.b   r5, 4[r4]
  FFF2B143  EF71              mov.l   r7, r1
  FFF2B145  EF62              mov.l   r6, r2
  FFF2B147  393E01            bsr.w   sub_FFF2B285  ; XREF OUT: 0xFFF2B285:sub_FFF2B285
  FFF2B14A  718506            add     #6, r8, r5
  FFF2B14D  4385              sub     r8, r5
  FFF2B14F  710204            add     #8+var_4, sp, r2
  FFF2B152  4B51              add     r5, r1
  FFF2B154  6623              mov.l   #2, r3
  FFF2B156  0558C4FE          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF2B15A  F50704            btst    #7, 8+var_4[sp].b
  FFF2B15D  FCDB52            scgeu.l r5
  FFF2B160  FB4254080000      mov.l   #byte_854, r4  ; XREF OUT: 0x00000854:byte_854
  FFF2B166  814D              mov.b   r5, 5[r4]
  FFF2B168  EF71              mov.l   r7, r1
  FFF2B16A  EF62              mov.l   r6, r2
  FFF2B16C  391901            bsr.w   sub_FFF2B285  ; XREF OUT: 0xFFF2B285:sub_FFF2B285
  FFF2B16F  718549            add     #49h, r8, r5 ; 'I'
  FFF2B172  4385              sub     r8, r5
  FFF2B174  FB225A080000      mov.l   #byte_85A, r2  ; XREF OUT: 0x0000085A:byte_85A
  FFF2B17A  4B51              add     r5, r1
  FFF2B17C  754310            mov.l   #10h, r3
  FFF2B17F  052FC4FE          bsr.a   sub_FFF175AE  ; XREF OUT: 0xFFF175AE:sub_FFF175AE
  FFF2B183  3F6805            rtsd    #14h, r6-r8
