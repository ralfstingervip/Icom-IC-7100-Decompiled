; ============================================================================
; Function: sub_FFF09C4D
; Address:  0xFFF09C4D - 0xFFF09C73 (size=38 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF1CF2E (sub_FFF1CF2E) [Code_Near_Call]
; ============================================================================

sub_FFF09C4D:
  ; XREF IN: 0xFFF7DBA4(Data_Offset)
  FFF09C4D  7EA6              push.l  r6
  FFF09C4F  FB227981F9FF      mov.l   #(aSx3393DvChecks+10h), r2; "SX-3393 Adjust"  ; XREF OUT: 0xFFF98179
  FFF09C55  FB12C6890000      mov.l   #byte_89C6, r1  ; XREF OUT: 0x000089C6:byte_89C6
  FFF09C5B  66E3              mov.l   #0Eh, r3
  FFF09C5D  059E1907          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF09C61  6626              mov.l   #2, r6
  FFF09C63  6101              cmp     #0, r1
  FFF09C65  19                bne.s   loc_FFF09C6E  ; XREF OUT: 0xFFF09C6E:loc_FFF09C6E
  FFF09C66  6611              mov.l   #1, r1
  FFF09C68  05C63201          bsr.a   sub_FFF1CF2E  ; XREF OUT: 0xFFF1CF2E:sub_FFF1CF2E
  FFF09C6C  6606              mov.l   #0, r6
loc_FFF09C6E:
  ; XREF IN: 0xFFF09C65(Code_Near_Jump)
  FFF09C6E  EF61              mov.l   r6, r1
  FFF09C70  3F6601            rtsd    #4, r6-r6
