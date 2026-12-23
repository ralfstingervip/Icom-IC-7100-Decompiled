; ============================================================================
; Function: sub_FFF4E683
; Address:  0xFFF4E683 - 0xFFF4E6B0 (size=45 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF28DE1 (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28F5E (sub_FFF28ED0) [Code_Near_Call]
;   <- 0xFFF290C3 (sub_FFF28FBC) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF453E0 (sub_FFF453E0) [Code_Near_Call]
;   -> 0xFFF4E675 (sub_FFF4E675) [Code_Near_Call]
;   -> 0xFFF44E23 (sub_FFF44E23) [Code_Near_Jump]
; ============================================================================

sub_FFF4E683:
  ; XREF IN: 0xFFF28DE1(Code_Near_Call), 0xFFF28F5E(Code_Near_Call), 0xFFF290C3(Code_Near_Call)
  FFF4E683  FB32F5AA0000      mov.l   #byte_AAF5, r3  ; XREF OUT: 0x0000AAF5:byte_AAF5
  FFF4E689  5834              movu.b  [r3], r4
  FFF4E68B  FB2203E70000      mov.l   #byte_E703, r2  ; XREF OUT: 0x0000E703:byte_E703
  FFF4E691  5825              movu.b  [r2], r5
  FFF4E693  6104              cmp     #0, r4
  FFF4E695  2010              beq.b   loc_FFF4E6A5  ; XREF OUT: 0xFFF4E6A5:loc_FFF4E6A5
  FFF4E697  6115              cmp     #1, r5
  FFF4E699  2016              beq.b   loc_FFF4E6AF  ; XREF OUT: 0xFFF4E6AF:loc_FFF4E6AF
  FFF4E69B  F82401            mov.b   #1, [r2]
  FFF4E69E  6621              mov.l   #2, r1
  FFF4E6A0  05406DFF          bsr.a   sub_FFF453E0  ; XREF OUT: 0xFFF453E0:sub_FFF453E0
  FFF4E6A4  0F                bra.s   loc_FFF4E6AB  ; XREF OUT: 0xFFF4E6AB:loc_FFF4E6AB
loc_FFF4E6A5:
  ; XREF IN: 0xFFF4E695(Code_Near_Jump)
  FFF4E6A5  6105              cmp     #0, r5
  FFF4E6A7  10                beq.s   loc_FFF4E6AF  ; XREF OUT: 0xFFF4E6AF:loc_FFF4E6AF
  FFF4E6A8  39CDFF            bsr.w   sub_FFF4E675  ; XREF OUT: 0xFFF4E675:sub_FFF4E675
loc_FFF4E6AB:
  ; XREF IN: 0xFFF4E6A4(Code_Near_Jump)
  FFF4E6AB  047867FF          bra.a   sub_FFF44E23  ; XREF OUT: 0xFFF44E23:sub_FFF44E23
loc_FFF4E6AF:
  ; XREF IN: 0xFFF4E699(Code_Near_Jump), 0xFFF4E6A7(Code_Near_Jump)
  FFF4E6AF  02                rts
