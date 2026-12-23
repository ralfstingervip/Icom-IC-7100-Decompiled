; ============================================================================
; Function: sub_FFF39BFF
; Address:  0xFFF39BFF - 0xFFF39C18 (size=25 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF372A8 (sub_FFF372A8) [Code_Near_Call]
; ============================================================================

sub_FFF39BFF:
  ; XREF IN: 0xFFF39B65(Data_Offset)
  FFF39BFF  7EA6              push.l  r6
  FFF39C01  FB2EFFFF00        mov.l   #byte_FFFF, r2  ; XREF OUT: 0x0000FFFF:byte_FFFF
  FFF39C06  66F1              mov.l   #0Fh, r1
  FFF39C08  05A0D6FF          bsr.a   sub_FFF372A8  ; XREF OUT: 0xFFF372A8:sub_FFF372A8
  FFF39C0C  6646              mov.l   #4, r6
  FFF39C0E  6111              cmp     #1, r1
  FFF39C10  1B                bne.s   loc_FFF39C13  ; XREF OUT: 0xFFF39C13:loc_FFF39C13
  FFF39C11  6626              mov.l   #2, r6
loc_FFF39C13:
  ; XREF IN: 0xFFF39C10(Code_Near_Jump)
  FFF39C13  EF61              mov.l   r6, r1
  FFF39C15  3F6601            rtsd    #4, r6-r6
