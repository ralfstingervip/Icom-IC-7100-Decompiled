; ============================================================================
; Function: sub_FFF7CAC7
; Address:  0xFFF7CAC7 - 0xFFF7CAE4 (size=29 bytes, chunks=1)
; Callers (8):
;   <- 0xFFF7C653 (sub_FFF7B5F3) [Code_Near_Call]
;   <- 0xFFF7C673 (sub_FFF7B5F3) [Code_Near_Call]
;   <- 0xFFF7C68D (sub_FFF7B5F3) [Code_Near_Call]
;   <- 0xFFF7C6B0 (sub_FFF7B5F3) [Code_Near_Call]
;   <- 0xFFF7C6FC (sub_FFF7B5F3) [Code_Near_Call]
;   <- 0xFFF7C74D (sub_FFF7B5F3) [Code_Near_Call]
;   <- 0xFFF7C7AD (sub_FFF7B5F3) [Code_Near_Call]
;   <- 0xFFF7C83C (sub_FFF7B5F3) [Code_Near_Call]
; ============================================================================

sub_FFF7CAC7:
  ; XREF IN: 0xFFF7C653(Code_Near_Call), 0xFFF7C673(Code_Near_Call), 0xFFF7C68D(Code_Near_Call), 0xFFF7C6B0(Code_Near_Call), 0xFFF7C6FC(Code_Near_Call), 0xFFF7C74D(Code_Near_Call), 0xFFF7C7AD(Code_Near_Call), 0xFFF7C83C(Code_Near_Call)
  FFF7CAC7  5815              movu.b  [r1], r5
  FFF7CAC9  6105              cmp     #0, r5
  FFF7CACB  11                beq.s   loc_FFF7CAD4  ; XREF OUT: 0xFFF7CAD4:loc_FFF7CAD4
  FFF7CACC  4321              sub     r2, r1
  FFF7CACE  76010002          cmp     #200h, r1
  FFF7CAD2  2805              bge.b   loc_FFF7CAD7  ; XREF OUT: 0xFFF7CAD7:loc_FFF7CAD7
loc_FFF7CAD4:
  ; XREF IN: 0xFFF7CACB(Code_Near_Jump)
  FFF7CAD4  6601              mov.l   #0, r1
  FFF7CAD6  02                rts
loc_FFF7CAD7:
  ; XREF IN: 0xFFF7CAD2(Code_Near_Jump)
  FFF7CAD7  FB420C2C0000      mov.l   #byte_2C0C, r4  ; XREF OUT: 0x00002C0C:byte_2C0C
  FFF7CADD  F84A5004          mov.l   #450h, [r4]
  FFF7CAE1  6611              mov.l   #1, r1
  FFF7CAE3  02                rts
