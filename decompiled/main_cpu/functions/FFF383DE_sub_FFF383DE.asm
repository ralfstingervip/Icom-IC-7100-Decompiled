; ============================================================================
; Function: sub_FFF383DE
; Address:  0xFFF383DE - 0xFFF3840A (size=44 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF435B5 (sub_FFF435B5) [Code_Near_Call]
;   -> 0xFFF4361A (sub_FFF4361A) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
;   -> 0xFFF36FBC (sub_FFF36FBC) [Code_Near_Call]
; ============================================================================

sub_FFF383DE:
  ; XREF IN: 0xFFF3840E(Data_Offset)
  FFF383DE  05CCB100          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF383E2  6101              cmp     #0, r1
  FFF383E4  16                beq.s   loc_FFF383EA  ; XREF OUT: 0xFFF383EA:loc_FFF383EA
  FFF383E5  05D0B100          bsr.a   sub_FFF435B5  ; XREF OUT: 0xFFF435B5:sub_FFF435B5
  FFF383E9  0D                bra.s   loc_FFF383EE  ; XREF OUT: 0xFFF383EE:loc_FFF383EE
loc_FFF383EA:
  ; XREF IN: 0xFFF383E4(Code_Near_Jump)
  FFF383EA  0530B200          bsr.a   sub_FFF4361A  ; XREF OUT: 0xFFF4361A:sub_FFF4361A
loc_FFF383EE:
  ; XREF IN: 0xFFF383E9(Code_Near_Jump)
  FFF383EE  39F0EF            bsr.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
  FFF383F1  05B9B100          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF383F5  6101              cmp     #0, r1
  FFF383F7  2012              beq.b   loc_FFF38409  ; XREF OUT: 0xFFF38409:loc_FFF38409
  FFF383F9  754223            mov.l   #23h, r2 ; '#'
  FFF383FC  6611              mov.l   #1, r1
  FFF383FE  39BEEB            bsr.w   sub_FFF36FBC  ; XREF OUT: 0xFFF36FBC:sub_FFF36FBC
  FFF38401  FB5239080000      mov.l   #byte_839, r5  ; XREF OUT: 0x00000839:byte_839
  FFF38407  C351              mov.b   r1, [r5]
loc_FFF38409:
  ; XREF IN: 0xFFF383F7(Code_Near_Jump)
  FFF38409  02                rts
