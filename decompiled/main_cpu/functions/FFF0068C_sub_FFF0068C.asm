; ============================================================================
; Function: sub_FFF0068C
; Address:  0xFFF0068C - 0xFFF0069A (size=63 bytes, chunks=2)
; Callers (12):
;   <- 0xFFF5DB73 (sub_FFF5DB71) [Code_Near_Jump]
;   <- 0xFFF5E530 (sub_FFF5E522) [Code_Near_Call]
;   <- 0xFFF5F6A8 (sub_FFF5F679) [Code_Near_Call]
;   <- 0xFFF5FADA (sub_FFF5FAC8) [Code_Near_Call]
;   <- 0xFFF5FBC1 (sub_FFF5FB2F) [Code_Near_Call]
;   <- 0xFFF5FC13 (sub_FFF5FB2F) [Code_Near_Call]
;   <- 0xFFF612DA (sub_FFF6129E) [Code_Near_Call]
;   <- 0xFFF61C4B (sub_FFF61C24) [Code_Near_Call]
;   <- 0xFFF63D64 (sub_FFF63D4F) [Code_Near_Call]
;   <- 0xFFF64652 (sub_FFF6462B) [Code_Near_Call]
;   <- 0xFFF646B8 (sub_FFF646A8) [Code_Near_Call]
;   <- 0xFFF7A539 (sub_FFF7A535) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0059E (sub_FFF00650) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF0068C..0xFFF0069A ---
sub_FFF0068C:
  ; XREF IN: 0xFFF5DB73(Code_Near_Jump), 0xFFF5E530(Code_Near_Call), 0xFFF5F6A8(Code_Near_Call), 0xFFF5FADA(Code_Near_Call), 0xFFF5FBC1(Code_Near_Call), 0xFFF5FC13(Code_Near_Call), 0xFFF612DA(Code_Near_Call), 0xFFF61C4B(Code_Near_Call), ... (+4)
  FFF0068C  7EC0              pushc   psw
  FFF0068E  6EEF              pushm   r14-r15
  FFF00690  FBE2DA10F0FF      mov.l   #sub_FFF010DA, r14  ; XREF OUT: 0xFFF010DA:sub_FFF010DA
  FFF00696  0408FFFF          bra.a   loc_FFF0059E  ; XREF OUT: 0xFFF0059E:loc_FFF0059E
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
