; ============================================================================
; Function: sub_803071C
; Address:  0x0803071C - 0x08030752 (size=54 bytes, chunks=1)
; Callers (104):
;   <- 0x0802EE0A (sub_802ED60) [Code_Near_Call]
;   <- 0x08031D84 (sub_8031CEE) [Code_Near_Call]
;   <- 0x08031DA2 (sub_8031CEE) [Code_Near_Call]
;   <- 0x08031DBE (sub_8031CEE) [Code_Near_Call]
;   <- 0x08036252 (sub_8036142) [Code_Near_Call]
;   <- 0x080367D6 (sub_8036142) [Code_Near_Call]
;   <- 0x080367EE (sub_8036142) [Code_Near_Call]
;   <- 0x080381F6 (sub_8036142) [Code_Near_Call]
;   <- 0x08038212 (sub_8036142) [Code_Near_Call]
;   <- 0x08038E6E (sub_8036142) [Code_Near_Call]
;   <- 0x08039B38 (sub_8036142) [Code_Near_Call]
;   <- 0x0803C800 (sub_803C704) [Code_Near_Call]
;   <- 0x0803CBD2 (sub_803CA42) [Code_Near_Call]
;   <- 0x0803D05E (sub_803CECC) [Code_Near_Call]
;   <- 0x0803D076 (sub_803CECC) [Code_Near_Call]
;   <- 0x0803DB44 (sub_803DAAE) [Code_Near_Call]
;   <- 0x0803DC3A (sub_803DB9E) [Code_Near_Call]
;   <- 0x0803DC5C (sub_803DB9E) [Code_Near_Call]
;   <- 0x0803DE9A (sub_803DDD0) [Code_Near_Call]
;   <- 0x0803E38A (sub_803E360) [Code_Near_Call]
;   <- 0x0803ED9E (sub_803EC18) [Code_Near_Call]
;   <- 0x0803EDB8 (sub_803EC18) [Code_Near_Call]
;   <- 0x08040330 (sub_80402C2) [Code_Near_Call]
;   <- 0x08040FFC (sub_8040F7C) [Code_Near_Call]
;   <- 0x0804104E (sub_8040F7C) [Code_Near_Call]
;   <- 0x0804109E (sub_8040F7C) [Code_Near_Call]
;   <- 0x080411D0 (sub_80410E0) [Code_Near_Call]
;   <- 0x08041244 (sub_80410E0) [Code_Near_Call]
;   <- 0x080412AE (sub_80410E0) [Code_Near_Call]
;   <- 0x080413BE (sub_8041338) [Code_Near_Call]
;   <- 0x08041410 (sub_8041338) [Code_Near_Call]
;   <- 0x08041460 (sub_8041338) [Code_Near_Call]
;   <- 0x08041598 (sub_8041510) [Code_Near_Call]
;   <- 0x080415EA (sub_8041510) [Code_Near_Call]
;   <- 0x0804163A (sub_8041510) [Code_Near_Call]
;   <- 0x080417C4 (sub_8041746) [Code_Near_Call]
;   <- 0x08041814 (sub_8041746) [Code_Near_Call]
;   <- 0x08041864 (sub_8041746) [Code_Near_Call]
;   <- 0x08041CE4 (sub_8041C5C) [Code_Near_Call]
;   <- 0x08041D36 (sub_8041C5C) [Code_Near_Call]
;   <- 0x08041D86 (sub_8041C5C) [Code_Near_Call]
;   <- 0x08041F18 (sub_8041E90) [Code_Near_Call]
;   <- 0x08041F6A (sub_8041E90) [Code_Near_Call]
;   <- 0x08041FBA (sub_8041E90) [Code_Near_Call]
;   <- 0x08042324 (sub_804229C) [Code_Near_Call]
;   <- 0x08042376 (sub_804229C) [Code_Near_Call]
;   <- 0x080423C6 (sub_804229C) [Code_Near_Call]
;   <- 0x080424B8 (sub_8042430) [Code_Near_Call]
;   <- 0x0804250A (sub_8042430) [Code_Near_Call]
;   <- 0x0804255A (sub_8042430) [Code_Near_Call]
;   ... (54 more callers)
; ============================================================================

sub_803071C:
  ; XREF IN: 0x0802EE0A(Code_Near_Call), 0x08031D84(Code_Near_Call), 0x08031DA2(Code_Near_Call), 0x08031DBE(Code_Near_Call), 0x08036252(Code_Near_Call), 0x080367D6(Code_Near_Call), 0x080367EE(Code_Near_Call), 0x080381F6(Code_Near_Call), ... (+96)
  0803071C  00F10103          ADD.W   R3, R0, #1
  08030720  8107              LSLS    R1, R0, #0x1E
  08030722  04D0              BEQ     loc_803072E  ; XREF OUT: 0x0803072E:loc_803072E
loc_8030724:
  ; XREF IN: 0x0803072C(Code_Near_Jump)
  08030724  10F8011B          LDRB.W  R1, [R0],#1
  08030728  89B1              CBZ     R1, loc_803074E  ; XREF OUT: 0x0803074E:loc_803074E
  0803072A  8107              LSLS    R1, R0, #0x1E
  0803072C  FAD1              BNE     loc_8030724  ; XREF OUT: 0x08030724:loc_8030724
loc_803072E:
  ; XREF IN: 0x08030722(Code_Near_Jump)
  0803072E  0268              LDR     R2, [R0]
loc_8030730:
  ; XREF IN: 0x08030740(Code_Near_Jump)
  08030730  B2F10131          SUBS.W  R1, R2, #0x1010101
  08030734  9143              BICS    R1, R2
  08030736  11F0803F          TST.W   R1, #0x80808080
  0803073A  04BF              ITT EQ
  0803073C  50F8042F          LDREQ.W R2, [R0,#4]!
  08030740  F6E7              BEQ     loc_8030730  ; XREF OUT: 0x08030730:loc_8030730
  08030742  10F8011B          LDRB.W  R1, [R0],#1
loc_8030746:
  ; XREF IN: 0x0803074C(Code_Near_Jump)
  08030746  11B1              CBZ     R1, loc_803074E  ; XREF OUT: 0x0803074E:loc_803074E
  08030748  10F8011B          LDRB.W  R1, [R0],#1
  0803074C  FBE7              B       loc_8030746  ; XREF OUT: 0x08030746:loc_8030746
loc_803074E:
  ; XREF IN: 0x08030728(Code_Near_Jump), 0x08030746(Code_Near_Jump)
  0803074E  C01A              SUBS    R0, R0, R3
  08030750  7047              BX      LR
