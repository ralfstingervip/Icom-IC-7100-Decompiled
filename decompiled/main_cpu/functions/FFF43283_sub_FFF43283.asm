; ============================================================================
; Function: sub_FFF43283
; Address:  0xFFF43283 - 0xFFF43325 (size=162 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF28CDF (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28EE2 (sub_FFF28ED0) [Code_Near_Call]
;   <- 0xFFF2905B (sub_FFF28FBC) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF43325 (sub_FFF43325) [Code_Near_Call]
;   -> 0xFFF43463 (sub_FFF43463) [Code_Near_Call]
;   -> 0xFFF24386 (sub_FFF24386) [Code_Near_Call]
;   -> 0xFFF4356F (sub_FFF4356F) [Code_Near_Call]
; ============================================================================

sub_FFF43283:
  ; XREF IN: 0xFFF28CDF(Code_Near_Call), 0xFFF28EE2(Code_Near_Call), 0xFFF2905B(Code_Near_Call)
  FFF43283  7EA6              push.l  r6
  FFF43285  FB4216DA0000      mov.l   #byte_DA16, r4  ; XREF OUT: 0x0000DA16:byte_DA16
  FFF4328B  B0C5              movu.b  2[r4], r5
  FFF4328D  6125              cmp     #2, r5
  FFF4328F  2805              bge.b   loc_FFF43294  ; XREF OUT: 0xFFF43294:loc_FFF43294
  FFF43291  389100            bra.w   loc_FFF43322  ; XREF OUT: 0xFFF43322:loc_FFF43322
loc_FFF43294:
  ; XREF IN: 0xFFF4328F(Code_Near_Jump)
  FFF43294  3C4200            mov.b   #0, 2[r4]
  FFF43297  FB42B7D50000      mov.l   #byte_D5B7, r4  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF4329D  5845              movu.b  [r4], r5
  FFF4329F  6105              cmp     #0, r5
  FFF432A1  213D              bne.b   loc_FFF432DE  ; XREF OUT: 0xFFF432DE:loc_FFF432DE
  FFF432A3  FB52C4B50000      mov.l   #byte_B5C4, r5  ; XREF OUT: 0x0000B5C4:byte_B5C4
  FFF432A9  FB42ECB10000      mov.l   #byte_B1EC, r4  ; XREF OUT: 0x0000B1EC:byte_B1EC
  FFF432AF  B05E              movu.b  1[r5], r6
  FFF432B1  B04B              movu.b  1[r4], r3
  FFF432B3  4736              cmp     r3, r6
  FFF432B5  2029              beq.b   loc_FFF432DE  ; XREF OUT: 0xFFF432DE:loc_FFF432DE
  FFF432B7  6611              mov.l   #1, r1
  FFF432B9  EF62              mov.l   r6, r2
  FFF432BB  396A00            bsr.w   sub_FFF43325  ; XREF OUT: 0xFFF43325:sub_FFF43325
  FFF432BE  6101              cmp     #0, r1
  FFF432C0  201E              beq.b   loc_FFF432DE  ; XREF OUT: 0xFFF432DE:loc_FFF432DE
  FFF432C2  FB42ECB10000      mov.l   #byte_B1EC, r4  ; XREF OUT: 0x0000B1EC:byte_B1EC
  FFF432C8  804E              mov.b   r6, 1[r4]
  FFF432CA  EF61              mov.l   r6, r1
  FFF432CC  399701            bsr.w   sub_FFF43463  ; XREF OUT: 0xFFF43463:sub_FFF43463
  FFF432CF  FB426ADB0000      mov.l   #byte_DB6A, r4  ; XREF OUT: 0x0000DB6A:byte_DB6A
  FFF432D5  5845              movu.b  [r4], r5
  FFF432D7  6105              cmp     #0, r5
  FFF432D9  1D                bne.s   loc_FFF432DE  ; XREF OUT: 0xFFF432DE:loc_FFF432DE
  FFF432DA  05AC10FE          bsr.a   sub_FFF24386  ; XREF OUT: 0xFFF24386:sub_FFF24386
loc_FFF432DE:
  ; XREF IN: 0xFFF432A1(Code_Near_Jump), 0xFFF432B5(Code_Near_Jump), 0xFFF432C0(Code_Near_Jump), 0xFFF432D9(Code_Near_Jump)
  FFF432DE  FB52C4B50000      mov.l   #byte_B5C4, r5  ; XREF OUT: 0x0000B5C4:byte_B5C4
  FFF432E4  FB42ECB10000      mov.l   #byte_B1EC, r4  ; XREF OUT: 0x0000B1EC:byte_B1EC
  FFF432EA  5856              movu.b  [r5], r6
  FFF432EC  5843              movu.b  [r4], r3
  FFF432EE  4736              cmp     r3, r6
  FFF432F0  2029              beq.b   loc_FFF43319  ; XREF OUT: 0xFFF43319:loc_FFF43319
  FFF432F2  6601              mov.l   #0, r1
  FFF432F4  EF62              mov.l   r6, r2
  FFF432F6  392F00            bsr.w   sub_FFF43325  ; XREF OUT: 0xFFF43325:sub_FFF43325
  FFF432F9  6101              cmp     #0, r1
  FFF432FB  201E              beq.b   loc_FFF43319  ; XREF OUT: 0xFFF43319:loc_FFF43319
  FFF432FD  FB42ECB10000      mov.l   #byte_B1EC, r4  ; XREF OUT: 0x0000B1EC:byte_B1EC
  FFF43303  C346              mov.b   r6, [r4]
  FFF43305  EF61              mov.l   r6, r1
  FFF43307  396802            bsr.w   sub_FFF4356F  ; XREF OUT: 0xFFF4356F:sub_FFF4356F
  FFF4330A  FB426ADB0000      mov.l   #byte_DB6A, r4  ; XREF OUT: 0x0000DB6A:byte_DB6A
  FFF43310  5845              movu.b  [r4], r5
  FFF43312  6105              cmp     #0, r5
  FFF43314  1D                bne.s   loc_FFF43319  ; XREF OUT: 0xFFF43319:loc_FFF43319
  FFF43315  057110FE          bsr.a   sub_FFF24386  ; XREF OUT: 0xFFF24386:sub_FFF24386
loc_FFF43319:
  ; XREF IN: 0xFFF432F0(Code_Near_Jump), 0xFFF432FB(Code_Near_Jump), 0xFFF43314(Code_Near_Jump)
  FFF43319  FB426ADB0000      mov.l   #byte_DB6A, r4  ; XREF OUT: 0x0000DB6A:byte_DB6A
  FFF4331F  F84400            mov.b   #0, [r4]
loc_FFF43322:
  ; XREF IN: 0xFFF43291(Code_Near_Jump)
  FFF43322  3F6601            rtsd    #4, r6-r6
