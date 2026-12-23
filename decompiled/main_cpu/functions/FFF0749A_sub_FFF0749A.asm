; ============================================================================
; Function: sub_FFF0749A
; Address:  0xFFF0749A - 0xFFF07504 (size=106 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF07779 (sub_FFF076D6) [Code_Near_Call]
;   <- 0xFFF09DC5 (sub_FFF09D8E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0E601 (sub_FFF0E601) [Code_Near_Call]
; ============================================================================

sub_FFF0749A:
  ; XREF IN: 0xFFF07779(Code_Near_Call), 0xFFF09DC5(Code_Near_Call)
  FFF0749A  6E69              pushm   r6-r9
  FFF0749C  6040              sub     #4, sp
  FFF0749E  5815              movu.b  [r1], r5
  FFF074A0  F80401            mov.b   #1, 4+var_4[sp]
  FFF074A3  6A45              shar    #4, r5
  FFF074A5  5B54              movu.b  r5, r4
  FFF074A7  6114              cmp     #1, r4
  FFF074A9  2A56              bgt.b   loc_FFF074FF  ; XREF OUT: 0xFFF074FF:loc_FFF074FF
  FFF074AB  8084              mov.b   r4, 4+var_2[sp]
  FFF074AD  FD3814            movu.b  [r1+], r4
  FFF074B0  64F4              and     #0Fh, r4
  FFF074B2  6114              cmp     #1, r4
  FFF074B4  2A4B              bgt.b   loc_FFF074FF  ; XREF OUT: 0xFFF074FF:loc_FFF074FF
  FFF074B6  591901            movu.b  1[r1], r9
  FFF074B9  5816              movu.b  [r1], r6
  FFF074BB  808C              mov.b   r4, 4+var_1[sp]
  FFF074BD  FDA493            shar    #4, r9, r3
  FFF074C0  64F9              and     #0Fh, r9
  FFF074C2  6176              cmp     #7, r6
  FFF074C4  2A3B              bgt.b   loc_FFF074FF  ; XREF OUT: 0xFFF074FF:loc_FFF074FF
  FFF074C6  5B37              movu.b  r3, r7
  FFF074C8  6177              cmp     #7, r7
  FFF074CA  2A35              bgt.b   loc_FFF074FF  ; XREF OUT: 0xFFF074FF:loc_FFF074FF
  FFF074CC  6179              cmp     #7, r9
  FFF074CE  2A31              bgt.b   loc_FFF074FF  ; XREF OUT: 0xFFF074FF:loc_FFF074FF
  FFF074D0  6C66              shll    #6, r6
  FFF074D2  6C37              shll    #3, r7
  FFF074D4  4B76              add     r7, r6
  FFF074D6  6621              mov.l   #2, r1
  FFF074D8  4B96              add     r9, r6
  FFF074DA  05277100          bsr.a   sub_FFF0E601  ; XREF OUT: 0xFFF0E601:sub_FFF0E601
  FFF074DE  5F63              movu.w  r6, r3
  FFF074E0  6604              mov.l   #0, r4
  FFF074E2  FB827C86F8FF      mov.l   #unk_FFF8867C, r8  ; XREF OUT: 0xFFF8867C:unk_FFF8867C
loc_FFF074E8:
  ; XREF IN: 0xFFF074F4(Code_Near_Jump)
  FFF074E8  FD3985            movu.w  [r8+], r5
  FFF074EB  4753              cmp     r5, r3
  FFF074ED  11                beq.s   loc_FFF074F6  ; XREF OUT: 0xFFF074F6:loc_FFF074F6
  FFF074EE  6214              add     #1, r4
  FFF074F0  5B44              movu.b  r4, r4
  FFF074F2  4714              cmp     r1, r4
  FFF074F4  2BF4              ble.b   loc_FFF074E8  ; XREF OUT: 0xFFF074E8:loc_FFF074E8
loc_FFF074F6:
  ; XREF IN: 0xFFF074ED(Code_Near_Jump)
  FFF074F6  4714              cmp     r1, r4
  FFF074F8  2A07              bgt.b   loc_FFF074FF  ; XREF OUT: 0xFFF074FF:loc_FFF074FF
  FFF074FA  800C              mov.b   r4, 4+var_3[sp]
  FFF074FC  F80400            mov.b   #0, 4+var_4[sp]
loc_FFF074FF:
  ; XREF IN: 0xFFF074A9(Code_Near_Jump), 0xFFF074B4(Code_Near_Jump), 0xFFF074C4(Code_Near_Jump), 0xFFF074CA(Code_Near_Jump), 0xFFF074CE(Code_Near_Jump), 0xFFF074F8(Code_Near_Jump)
  FFF074FF  EC01              mov.l   4+var_4[sp], r1
  FFF07501  3F6905            rtsd    #14h, r6-r9
