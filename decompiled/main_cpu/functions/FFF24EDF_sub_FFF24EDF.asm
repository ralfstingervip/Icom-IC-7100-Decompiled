; ============================================================================
; Function: sub_FFF24EDF
; Address:  0xFFF24EDF - 0xFFF24F2D (size=78 bytes, chunks=1)
; Callers (27):
;   <- 0xFFF0F4EB (sub_FFF0F487) [Code_Near_Call]
;   <- 0xFFF108AE (sub_FFF107BA) [Code_Near_Call]
;   <- 0xFFF10B5E (sub_FFF10B47) [Code_Near_Jump]
;   <- 0xFFF1CD7E (sub_FFF1CD23) [Code_Near_Call]
;   <- 0xFFF1F2DC (sub_FFF1F2A9) [Code_Near_Call]
;   <- 0xFFF1F30E (sub_FFF1F2E7) [Code_Near_Call]
;   <- 0xFFF20CBB (sub_FFF20C9D) [Code_Near_Call]
;   <- 0xFFF20D60 (sub_FFF20CDB) [Code_Near_Jump]
;   <- 0xFFF20F73 (sub_FFF20F3B) [Code_Near_Jump]
;   <- 0xFFF211BF (sub_FFF211A1) [Code_Near_Call]
;   <- 0xFFF211E4 (sub_FFF211C6) [Code_Near_Call]
;   <- 0xFFF211F9 (sub_FFF211EB) [Code_Near_Call]
;   <- 0xFFF2120E (sub_FFF21200) [Code_Near_Call]
;   <- 0xFFF213CD (sub_FFF21368) [Code_Near_Call]
;   <- 0xFFF2144A (sub_FFF213F4) [Code_Near_Call]
;   <- 0xFFF216EE (sub_FFF216C7) [Code_Near_Call]
;   <- 0xFFF2175B (sub_FFF21736) [Code_Near_Call]
;   <- 0xFFF24432 (sub_FFF243AA) [Code_Near_Call]
;   <- 0xFFF24FDF (sub_FFF24F9B) [Code_Near_Jump]
;   <- 0xFFF3F077 (sub_FFF3EFFB) [Code_Near_Call]
;   <- 0xFFF4204F (sub_FFF41F9C) [Code_Near_Call]
;   <- 0xFFF4C6EF (sub_FFF4C6B3) [Code_Near_Call]
;   <- 0xFFF54BB1 (sub_FFF549D4) [Code_Near_Call]
;   <- 0xFFF69AAF (sub_FFF699BB) [Code_Near_Call]
;   <- 0xFFF69BE5 (sub_FFF699BB) [Code_Near_Call]
;   <- 0xFFF6A46C (sub_FFF6A2BA) [Code_Near_Call]
;   <- 0xFFF6A514 (sub_FFF6A2BA) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF11A3B (sub_FFF11A3B) [Code_Near_Call]
; ============================================================================

sub_FFF24EDF:
  ; XREF IN: 0xFFF0F4EB(Code_Near_Call), 0xFFF108AE(Code_Near_Call), 0xFFF10B5E(Code_Near_Jump), 0xFFF1CD7E(Code_Near_Call), 0xFFF1F2DC(Code_Near_Call), 0xFFF1F30E(Code_Near_Call), 0xFFF20CBB(Code_Near_Call), 0xFFF20D60(Code_Near_Jump), ... (+19)
  FFF24EDF  6E67              pushm   r6-r7
  FFF24EE1  5B16              movu.b  r1, r6
  FFF24EE3  FB12FAAE0000      mov.l   #byte_AEFA, r1  ; XREF OUT: 0x0000AEFA:byte_AEFA
  FFF24EE9  5814              movu.b  [r1], r4
  FFF24EEB  EF27              mov.l   r2, r7
  FFF24EED  FB2292B6F9FF      mov.l   #unk_FFF9B692, r2  ; XREF OUT: 0xFFF9B692:unk_FFF9B692
  FFF24EF3  6C14              shll    #1, r4
  FFF24EF5  FDC163            shll    #1, r6, r3
  FFF24EF8  FEC424            movu.b  [r4, r2], r4
  FFF24EFB  FEC325            movu.b  [r3, r2], r5
  FFF24EFE  4754              cmp     r5, r4
  FFF24F00  292A              blt.b   loc_FFF24F2A  ; XREF OUT: 0xFFF24F2A:loc_FFF24F2A
  FFF24F02  6156              cmp     #5, r6
  FFF24F04  15                beq.s   loc_FFF24F09  ; XREF OUT: 0xFFF24F09:loc_FFF24F09
  FFF24F05  0536CBFE          bsr.a   sub_FFF11A3B  ; XREF OUT: 0xFFF11A3B:sub_FFF11A3B
loc_FFF24F09:
  ; XREF IN: 0xFFF24F04(Code_Near_Jump)
  FFF24F09  FB5243DA0000      mov.l   #byte_DA43, r5  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF24F0F  FB12FAAE0000      mov.l   #byte_AEFA, r1  ; XREF OUT: 0x0000AEFA:byte_AEFA
  FFF24F15  FB4200AF0000      mov.l   #byte_AF00, r4  ; XREF OUT: 0x0000AF00:byte_AF00
  FFF24F1B  3C5E00            mov.b   #0, 0Eh[r5]
  FFF24F1E  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF24F24  C316              mov.b   r6, [r1]
  FFF24F26  C347              mov.b   r7, [r4]
  FFF24F28  F054              bset    #4, [r5].b
loc_FFF24F2A:
  ; XREF IN: 0xFFF24F00(Code_Near_Jump)
  FFF24F2A  3F6702            rtsd    #8, r6-r7
