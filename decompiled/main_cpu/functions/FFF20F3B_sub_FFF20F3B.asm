; ============================================================================
; Function: sub_FFF20F3B
; Address:  0xFFF20F3B - 0xFFF20F77 (size=60 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF20FFB (sub_FFF20FC7) [Code_Near_Call]
;   <- 0xFFF21035 (sub_FFF21001) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF24EDF (sub_FFF24EDF) [Code_Near_Jump]
; ============================================================================

sub_FFF20F3B:
  ; XREF IN: 0xFFF20FFB(Code_Near_Call), 0xFFF21035(Code_Near_Call)
  FFF20F3B  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF20F41  B64D              movu.b  19h[r4], r5
  FFF20F43  6105              cmp     #0, r5
  FFF20F45  2113              bne.b   loc_FFF20F58  ; XREF OUT: 0xFFF20F58:loc_FFF20F58
  FFF20F47  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF20F4D  F454              btst    #4, [r5].b
  FFF20F4F  15                beq.s   loc_FFF20F54  ; XREF OUT: 0xFFF20F54:loc_FFF20F54
  FFF20F50  6645              mov.l   #4, r5
  FFF20F52  2E14              bra.b   loc_FFF20F66  ; XREF OUT: 0xFFF20F66:loc_FFF20F66
loc_FFF20F54:
  ; XREF IN: 0xFFF20F4F(Code_Near_Jump)
  FFF20F54  6655              mov.l   #5, r5
  FFF20F56  2E10              bra.b   loc_FFF20F66  ; XREF OUT: 0xFFF20F66:loc_FFF20F66
loc_FFF20F58:
  ; XREF IN: 0xFFF20F45(Code_Near_Jump)
  FFF20F58  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF20F5E  F453              btst    #3, [r5].b
  FFF20F60  14                beq.s   loc_FFF20F64  ; XREF OUT: 0xFFF20F64:loc_FFF20F64
  FFF20F61  6615              mov.l   #1, r5
  FFF20F63  0B                bra.s   loc_FFF20F66  ; XREF OUT: 0xFFF20F66:loc_FFF20F66
loc_FFF20F64:
  ; XREF IN: 0xFFF20F60(Code_Near_Jump)
  FFF20F64  6625              mov.l   #2, r5
loc_FFF20F66:
  ; XREF IN: 0xFFF20F52(Code_Near_Jump), 0xFFF20F56(Code_Near_Jump), 0xFFF20F63(Code_Near_Jump)
  FFF20F66  FB42FCAE0000      mov.l   #byte_AEFC, r4  ; XREF OUT: 0x0000AEFC:byte_AEFC
  FFF20F6C  C345              mov.b   r5, [r4]
  FFF20F6E  754264            mov.l   #64h, r2 ; 'd'
  FFF20F71  6651              mov.l   #5, r1
  FFF20F73  046C3F00          bra.a   sub_FFF24EDF  ; XREF OUT: 0xFFF24EDF:sub_FFF24EDF
