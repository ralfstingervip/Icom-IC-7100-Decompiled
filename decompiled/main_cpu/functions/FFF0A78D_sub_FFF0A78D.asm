; ============================================================================
; Function: sub_FFF0A78D
; Address:  0xFFF0A78D - 0xFFF0A7B1 (size=36 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF073D9 (sub_FFF073D9) [Code_Near_Call]
;   -> 0xFFF0738E (sub_FFF0738E) [Code_Near_Call]
; ============================================================================

sub_FFF0A78D:
  ; XREF IN: 0xFFF7DAFC(Data_Offset)
  FFF0A78D  7EA6              push.l  r6
  FFF0A78F  FB12C6890000      mov.l   #byte_89C6, r1  ; XREF OUT: 0x000089C6:byte_89C6
  FFF0A795  3944CC            bsr.w   sub_FFF073D9  ; XREF OUT: 0xFFF073D9:sub_FFF073D9
  FFF0A798  6606              mov.l   #0, r6
  FFF0A79A  6101              cmp     #0, r1
  FFF0A79C  200E              beq.b   loc_FFF0A7AA  ; XREF OUT: 0xFFF0A7AA:loc_FFF0A7AA
  FFF0A79E  FB12C7890000      mov.l   #byte_89C7, r1  ; XREF OUT: 0x000089C7:byte_89C7
  FFF0A7A4  39EACB            bsr.w   sub_FFF0738E  ; XREF OUT: 0xFFF0738E:sub_FFF0738E
  FFF0A7A7  6101              cmp     #0, r1
  FFF0A7A9  1B                bne.s   loc_FFF0A7AC  ; XREF OUT: 0xFFF0A7AC:loc_FFF0A7AC
loc_FFF0A7AA:
  ; XREF IN: 0xFFF0A79C(Code_Near_Jump)
  FFF0A7AA  6616              mov.l   #1, r6
loc_FFF0A7AC:
  ; XREF IN: 0xFFF0A7A9(Code_Near_Jump)
  FFF0A7AC  EF61              mov.l   r6, r1
  FFF0A7AE  3F6601            rtsd    #4, r6-r6
