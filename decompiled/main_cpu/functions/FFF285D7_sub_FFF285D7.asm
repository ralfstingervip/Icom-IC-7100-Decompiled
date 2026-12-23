; ============================================================================
; Function: sub_FFF285D7
; Address:  0xFFF285D7 - 0xFFF2860D (size=57 bytes, chunks=2)
; Callees (2):
;   -> 0xFFF28898 (sub_FFF28898) [Code_Near_Call]
;   -> 0xFFF28738 (sub_FFF28586) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF285D7..0xFFF2860D ---
sub_FFF285D7:
  FFF285D7  3CEF01            mov.b   #1, 1Fh[r6]
  FFF285DA  FB1222EA0000      mov.l   #byte_EA22, r1  ; XREF OUT: 0x0000EA22:byte_EA22
  FFF285E0  39B802            bsr.w   sub_FFF28898  ; XREF OUT: 0xFFF28898:sub_FFF28898
  FFF285E3  711600            add     #0, r1, r6
  FFF285E6  3A5201            beq.w   loc_FFF28738  ; XREF OUT: 0xFFF28738:loc_FFF28738
  FFF285E9  EF71              mov.l   r7, r1
  FFF285EB  FB2222EA0000      mov.l   #byte_EA22, r2  ; XREF OUT: 0x0000EA22:byte_EA22
  FFF285F1  6683              mov.l   #8, r3
  FFF285F3  7F8F              smovf
  FFF285F5  6186              cmp     #8, r6
  FFF285F7  2405              bgtu.b  loc_FFF285FC  ; XREF OUT: 0xFFF285FC:loc_FFF285FC
  FFF285F9  383F01            bra.w   loc_FFF28738  ; XREF OUT: 0xFFF28738:loc_FFF28738
loc_FFF285FC:
  ; XREF IN: 0xFFF285F7(Code_Near_Jump)
  FFF285FC  3C782F            mov.b   #2Fh, 8[r7] ; '/'
  FFF285FF  6297              add     #9, r7
  FFF28601  FB2222EA0000      mov.l   #byte_EA22, r2  ; XREF OUT: 0x0000EA22:byte_EA22
  FFF28607  E12702            mov.l   8[r2], [r7]
  FFF2860A  3F6702            rtsd    #8, r6-r7
; --- Chunk 0xFFF28738..0xFFF2873B ---
loc_FFF28738:
  ; XREF IN: 0xFFF285B6(Code_Near_Jump), 0xFFF285E6(Code_Near_Jump), 0xFFF285F9(Code_Near_Jump)
  FFF28738  3F6702            rtsd    #8, r6-r7
