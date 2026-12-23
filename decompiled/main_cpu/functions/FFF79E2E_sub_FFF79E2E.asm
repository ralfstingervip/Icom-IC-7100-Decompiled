; ============================================================================
; Function: sub_FFF79E2E
; Address:  0xFFF79E2E - 0xFFF79E51 (size=35 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF79E5C (sub_FFF79E51) [Code_Near_Call]
;   <- 0xFFF79EB0 (sub_FFF79EA8) [Code_Near_Call]
;   <- 0xFFF79EDB (sub_FFF79ECF) [Code_Near_Call]
;   <- 0xFFF79F11 (sub_FFF79F05) [Code_Near_Call]
;   <- 0xFFF79F46 (sub_FFF79F3B) [Code_Near_Call]
; ============================================================================

sub_FFF79E2E:
  ; XREF IN: 0xFFF79E5C(Code_Near_Call), 0xFFF79EB0(Code_Near_Call), 0xFFF79EDB(Code_Near_Call), 0xFFF79F11(Code_Near_Call), 0xFFF79F46(Code_Near_Call)
  FFF79E2E  6A81              shar    #8, r1
  FFF79E30  5B11              movu.b  r1, r1
  FFF79E32  6101              cmp     #0, r1
  FFF79E34  291A              blt.b   loc_FFF79E4E  ; XREF OUT: 0xFFF79E4E:loc_FFF79E4E
  FFF79E36  FB42307FF8FF      mov.l   #unk_FFF87F30, r4  ; XREF OUT: 0xFFF87F30:unk_FFF87F30
  FFF79E3C  068441            cmp     [r4].l, r1
  FFF79E3F  280F              bge.b   loc_FFF79E4E  ; XREF OUT: 0xFFF79E4E:loc_FFF79E4E
  FFF79E41  FB52247FF8FF      mov.l   #byte_FFF87F24, r5; BE32 data -> 0xFFF87F44  ; XREF OUT: 0xFFF87F24:byte_FFF87F24
  FFF79E47  6C31              shll    #3, r1
  FFF79E49  4B15              add     r1, r5
  FFF79E4B  EC51              mov.l   [r5], r1
  FFF79E4D  02                rts
loc_FFF79E4E:
  ; XREF IN: 0xFFF79E34(Code_Near_Jump), 0xFFF79E3F(Code_Near_Jump)
  FFF79E4E  6601              mov.l   #0, r1
  FFF79E50  02                rts
