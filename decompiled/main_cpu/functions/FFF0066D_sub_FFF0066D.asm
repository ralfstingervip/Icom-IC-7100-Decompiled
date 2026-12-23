; ============================================================================
; Function: sub_FFF0066D
; Address:  0xFFF0066D - 0xFFF0067C (size=64 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF35CE3 (sub_FFF35CE1) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0059E (sub_FFF00650) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF0066D..0xFFF0067C ---
sub_FFF0066D:
  FFF0066D  03                nop
loc_FFF0066E:
  ; XREF IN: 0xFFF35CE3(Code_Near_Call)
  FFF0066E  7EC0              pushc   psw
  FFF00670  6EEF              pushm   r14-r15
  FFF00672  FBE25010F0FF      mov.l   #sub_FFF01050, r14  ; XREF OUT: 0xFFF01050:sub_FFF01050
  FFF00678  0426FFFF          bra.a   loc_FFF0059E  ; XREF OUT: 0xFFF0059E:loc_FFF0059E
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
