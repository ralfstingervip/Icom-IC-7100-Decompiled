; ============================================================================
; Function: sub_FFF00650
; Address:  0xFFF00650 - 0xFFF0065E (size=63 bytes, chunks=2)
; Callers (37):
;   <- 0xFFF005D9 (sub_FFF005CF) [Code_Near_Jump]
;   <- 0xFFF005E6 (sub_FFF005DB) [Code_Near_Jump]
;   <- 0xFFF0061E (sub_FFF00614) [Code_Near_Jump]
;   <- 0xFFF0062D (sub_FFF00623) [Code_Near_Jump]
;   <- 0xFFF0063C (sub_FFF00631) [Code_Near_Jump]
;   <- 0xFFF0064B (sub_FFF00641) [Code_Near_Jump]
;   <- 0xFFF00669 (sub_FFF0065F) [Code_Near_Jump]
;   <- 0xFFF00678 (sub_FFF0066D) [Code_Near_Jump]
;   <- 0xFFF00687 (sub_FFF0067D) [Code_Near_Jump]
;   <- 0xFFF00696 (sub_FFF0068C) [Code_Near_Jump]
;   <- 0xFFF5DB6D (sub_FFF5DB6B) [Code_Near_Jump]
;   <- 0xFFF5DB79 (sub_FFF5DB77) [Code_Near_Jump]
;   <- 0xFFF5E769 (sub_FFF5E522) [Code_Near_Call]
;   <- 0xFFF5FAEB (sub_FFF5FAC8) [Code_Near_Call]
;   <- 0xFFF5FBD4 (sub_FFF5FB2F) [Code_Near_Call]
;   <- 0xFFF5FBEC (sub_FFF5FB2F) [Code_Near_Call]
;   <- 0xFFF5FC22 (sub_FFF5FB2F) [Code_Near_Call]
;   <- 0xFFF61301 (sub_FFF6129E) [Code_Near_Call]
;   <- 0xFFF6130C (sub_FFF6129E) [Code_Near_Call]
;   <- 0xFFF61C74 (sub_FFF61C24) [Code_Near_Call]
;   <- 0xFFF63043 (sub_FFF62FAB) [Code_Near_Jump]
;   <- 0xFFF63068 (sub_FFF63047) [Code_Near_Jump]
;   <- 0xFFF63087 (sub_FFF6306C) [Code_Near_Jump]
;   <- 0xFFF630B1 (sub_FFF6308B) [Code_Near_Jump]
;   <- 0xFFF630C0 (sub_FFF630B5) [Code_Near_Jump]
;   <- 0xFFF630F1 (sub_FFF630CD) [Code_Near_Jump]
;   <- 0xFFF63125 (sub_FFF630F5) [Code_Near_Jump]
;   <- 0xFFF64433 (sub_FFF64428) [Code_Near_Jump]
;   <- 0xFFF64491 (sub_FFF64437) [Code_Near_Jump]
;   <- 0xFFF6453E (sub_FFF64495) [Code_Near_Jump]
;   <- 0xFFF6454D (sub_FFF64542) [Code_Near_Jump]
;   <- 0xFFF64578 (sub_FFF64551) [Code_Near_Jump]
;   <- 0xFFF645CC (sub_FFF645B6) [Code_Near_Jump]
;   <- 0xFFF645EB (sub_FFF645D0) [Code_Near_Jump]
;   <- 0xFFF64627 (sub_FFF64601) [Code_Near_Jump]
;   <- 0xFFF6467B (sub_FFF6462B) [Code_Near_Call]
;   <- 0xFFF7A54D (sub_FFF7A54B) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF00650..0xFFF0065E ---
sub_FFF00650:
  ; XREF IN: 0xFFF5DB6D(Code_Near_Jump), 0xFFF5DB79(Code_Near_Jump), 0xFFF5E769(Code_Near_Call), 0xFFF5FAEB(Code_Near_Call), 0xFFF5FBD4(Code_Near_Call), 0xFFF5FBEC(Code_Near_Call), 0xFFF5FC22(Code_Near_Call), 0xFFF61301(Code_Near_Call), ... (+19)
  FFF00650  7EC0              pushc   psw
  FFF00652  6EEF              pushm   r14-r15
  FFF00654  FBE2780FF0FF      mov.l   #sub_FFF00F78, r14  ; XREF OUT: 0xFFF00F78:sub_FFF00F78
  FFF0065A  0444FFFF          bra.a   loc_FFF0059E  ; XREF OUT: 0xFFF0059E:loc_FFF0059E
; --- Chunk 0xFFF0059E..0xFFF005CF ---
loc_FFF0059E:
  ; XREF IN: 0xFFF005D9(Code_Near_Jump), 0xFFF005E6(Code_Near_Jump), 0xFFF0061E(Code_Near_Jump), 0xFFF0062D(Code_Near_Jump), 0xFFF0063C(Code_Near_Jump), 0xFFF0064B(Code_Near_Jump), 0xFFF0065A(Code_Near_Jump), 0xFFF00669(Code_Near_Jump), ... (+3)
  FFF0059E  7EC3              pushc   fpsw
  FFF005A0  FD1F0F            mvfachi #0, A0, r15
  FFF005A3  7EAF              push.l  r15
  FFF005A5  FD1F2F            mvfacmi #0, A0, r15
  FFF005A8  6D0F              shll    #10h, r15
  FFF005AA  7EAF              push.l  r15
  FFF005AC  6E1D              pushm   r1-r13
  FFF005AE  ED0F12            mov.l   40h+arg_4[sp], r15
  FFF005B1  E5001312          mov.l   40h+arg_8[sp], 40h+arg_4[sp]
  FFF005B5  E70F13            mov.l   r15, 40h+arg_8[sp]
  FFF005B8  FBF24017F0FF      mov.l   #unk_FFF01740, r15  ; XREF OUT: 0xFFF01740:unk_FFF01740
  FFF005BE  ECFF              mov.l   [r15], r15
  FFF005C0  FD68F0            mvtc    r15, psw
  FFF005C3  FBF23CCCF7FF      mov.l   #unk_FFF7CC3C, r15  ; XREF OUT: 0xFFF7CC3C:unk_FFF7CC3C
  FFF005C9  EF01              mov.l   sp, r1
  FFF005CB  ECF0              mov.l   [r15], sp
  FFF005CD  7F0E              jmp     r14
