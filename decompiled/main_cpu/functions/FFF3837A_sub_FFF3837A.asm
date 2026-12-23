; ============================================================================
; Function: sub_FFF3837A
; Address:  0xFFF3837A - 0xFFF383A8 (size=46 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF36DC8 (sub_FFF36DC8) [Code_Near_Call]
;   -> 0xFFF368A8 (sub_FFF368A8) [Code_Near_Call]
;   -> 0xFFF3A18B (sub_FFF3A18B) [Code_Near_Call]
;   -> 0xFFF36857 (sub_FFF36857) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Jump]
; ============================================================================

sub_FFF3837A:
  ; XREF IN: 0xFFF383AC(Data_Offset)
  FFF3837A  054EEAFF          bsr.a   sub_FFF36DC8  ; XREF OUT: 0xFFF36DC8:sub_FFF36DC8
  FFF3837E  6101              cmp     #0, r1
  FFF38380  17                beq.s   loc_FFF38387  ; XREF OUT: 0xFFF38387:loc_FFF38387
  FFF38381  0527E5FF          bsr.a   sub_FFF368A8  ; XREF OUT: 0xFFF368A8:sub_FFF368A8
  FFF38385  2E20              bra.b   loc_FFF383A5  ; XREF OUT: 0xFFF383A5:loc_FFF383A5
loc_FFF38387:
  ; XREF IN: 0xFFF38380(Code_Near_Jump)
  FFF38387  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF3838D  F55732            btst    #7, 32h[r5].b
  FFF38390  2011              beq.b   loc_FFF383A1  ; XREF OUT: 0xFFF383A1:loc_FFF383A1
  FFF38392  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF38398  F5564A            btst    #6, 4Ah[r5].b
  FFF3839B  16                beq.s   loc_FFF383A1  ; XREF OUT: 0xFFF383A1:loc_FFF383A1
  FFF3839C  05EF1D00          bsr.a   sub_FFF3A18B  ; XREF OUT: 0xFFF3A18B:sub_FFF3A18B
  FFF383A0  0D                bra.s   loc_FFF383A5  ; XREF OUT: 0xFFF383A5:loc_FFF383A5
loc_FFF383A1:
  ; XREF IN: 0xFFF38390(Code_Near_Jump), 0xFFF3839B(Code_Near_Jump)
  FFF383A1  05B6E4FF          bsr.a   sub_FFF36857  ; XREF OUT: 0xFFF36857:sub_FFF36857
loc_FFF383A5:
  ; XREF IN: 0xFFF38385(Code_Near_Jump), 0xFFF383A0(Code_Near_Jump)
  FFF383A5  3839F0            bra.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
