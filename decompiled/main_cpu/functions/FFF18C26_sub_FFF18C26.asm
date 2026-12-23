; ============================================================================
; Function: sub_FFF18C26
; Address:  0xFFF18C26 - 0xFFF18C60 (size=58 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF1B914 (sub_FFF1B771) [Code_Near_Call]
;   <- 0xFFF1B91C (sub_FFF1B771) [Code_Near_Call]
;   <- 0xFFF1BA9D (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF1BAEC (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF1BB36 (sub_FFF1B9B1) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF246FB (sub_FFF246FB) [Code_Near_Call]
; ============================================================================

sub_FFF18C26:
  ; XREF IN: 0xFFF1B914(Code_Near_Call), 0xFFF1B91C(Code_Near_Call), 0xFFF1BA9D(Code_Near_Call), 0xFFF1BAEC(Code_Near_Call), 0xFFF1BB36(Code_Near_Call)
  FFF18C26  6E67              pushm   r6-r7
  FFF18C28  FB521C1DF8FF      mov.l   #unk_FFF81D1C, r5  ; XREF OUT: 0xFFF81D1C:unk_FFF81D1C
  FFF18C2E  FB32F0B10000      mov.l   #byte_B1F0, r3  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF18C34  FB6280B90000      mov.l   #byte_B980, r6  ; XREF OUT: 0x0000B980:byte_B980
  FFF18C3A  C653480D06        mov.b   0D48h[r5], 6[r3]
  FFF18C3F  C653680D05        mov.b   0D68h[r5], 5[r3]
  FFF18C44  C653880D04        mov.b   0D88h[r5], 4[r3]
  FFF18C49  F064              bset    #4, [r6].b
  FFF18C4B  FB72ABD50000      mov.l   #byte_D5AB, r7  ; XREF OUT: 0x0000D5AB:byte_D5AB
loc_FFF18C51:
  ; XREF IN: 0xFFF18C57(Code_Near_Jump), 0xFFF18C5B(Code_Near_Jump)
  FFF18C51  05AABA00          bsr.a   sub_FFF246FB  ; XREF OUT: 0xFFF246FB:sub_FFF246FB
  FFF18C55  F464              btst    #4, [r6].b
  FFF18C57  21FA              bne.b   loc_FFF18C51  ; XREF OUT: 0xFFF18C51:loc_FFF18C51
  FFF18C59  F470              btst    #0, [r7].b
  FFF18C5B  21F6              bne.b   loc_FFF18C51  ; XREF OUT: 0xFFF18C51:loc_FFF18C51
  FFF18C5D  3F6702            rtsd    #8, r6-r7
