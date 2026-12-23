; ============================================================================
; Function: sub_FFF544D3
; Address:  0xFFF544D3 - 0xFFF544F5 (size=34 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3CD48 (sub_FFF3CD48) [Code_Near_Jump]
;   <- 0xFFF54525 (sub_FFF54525) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF54D1B (sub_FFF54D1B) [Code_Near_Call]
;   -> 0xFFF54E36 (sub_FFF54E36) [Code_Near_Call]
;   -> 0xFFF4A2BD (sub_FFF4A2BD) [Code_Near_Call]
;   -> 0xFFF4AC54 (sub_FFF4AC54) [Code_Near_Call]
;   -> 0xFFF48764 (sub_FFF48764) [Code_Near_Call]
;   -> 0xFFF4881A (sub_FFF4881A) [Code_Near_Jump]
; ============================================================================

sub_FFF544D3:
  ; XREF IN: 0xFFF3CD48(Code_Near_Jump), 0xFFF54525(Code_Near_Call)
  FFF544D3  394808            bsr.w   sub_FFF54D1B  ; XREF OUT: 0xFFF54D1B:sub_FFF54D1B
  FFF544D6  396009            bsr.w   sub_FFF54E36  ; XREF OUT: 0xFFF54E36:sub_FFF54E36
  FFF544D9  6101              cmp     #0, r1
  FFF544DB  11                beq.s   loc_FFF544E4  ; XREF OUT: 0xFFF544E4:loc_FFF544E4
  FFF544DC  05E15DFF          bsr.a   sub_FFF4A2BD  ; XREF OUT: 0xFFF4A2BD:sub_FFF4A2BD
  FFF544E0  057467FF          bsr.a   sub_FFF4AC54  ; XREF OUT: 0xFFF4AC54:sub_FFF4AC54
loc_FFF544E4:
  ; XREF IN: 0xFFF544DB(Code_Near_Jump)
  FFF544E4  FB42E6E60000      mov.l   #byte_E6E6, r4  ; XREF OUT: 0x0000E6E6:byte_E6E6
  FFF544EA  F84401            mov.b   #1, [r4]
  FFF544ED  057742FF          bsr.a   sub_FFF48764  ; XREF OUT: 0xFFF48764:sub_FFF48764
  FFF544F1  042943FF          bra.a   sub_FFF4881A  ; XREF OUT: 0xFFF4881A:sub_FFF4881A
