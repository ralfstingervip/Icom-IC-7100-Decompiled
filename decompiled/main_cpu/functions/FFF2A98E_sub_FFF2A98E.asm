; ============================================================================
; Function: sub_FFF2A98E
; Address:  0xFFF2A98E - 0xFFF2A9CC (size=62 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF22110 (sub_FFF220DD) [Code_Near_Call]
;   <- 0xFFF2217B (sub_FFF22147) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF2AB79 (sub_FFF2AB79) [Code_Near_Call]
;   -> 0xFFF2A90F (sub_FFF2A90F) [Code_Near_Call]
; ============================================================================

sub_FFF2A98E:
  ; XREF IN: 0xFFF22110(Code_Near_Call), 0xFFF2217B(Code_Near_Call)
  FFF2A98E  6E67              pushm   r6-r7
  FFF2A990  5B16              movu.b  r1, r6
  FFF2A992  EF61              mov.l   r6, r1
  FFF2A994  EF27              mov.l   r2, r7
  FFF2A996  39E301            bsr.w   sub_FFF2AB79  ; XREF OUT: 0xFFF2AB79:sub_FFF2AB79
  FFF2A999  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF2A99F  F5574A            btst    #7, 4Ah[r5].b
  FFF2A9A2  2125              bne.b   loc_FFF2A9C7  ; XREF OUT: 0xFFF2A9C7:loc_FFF2A9C7
  FFF2A9A4  6106              cmp     #0, r6
  FFF2A9A6  1E                bne.s   loc_FFF2A9AC  ; XREF OUT: 0xFFF2A9AC:loc_FFF2A9AC
  FFF2A9A7  F5564A            btst    #6, 4Ah[r5].b
  FFF2A9AA  201D              beq.b   loc_FFF2A9C7  ; XREF OUT: 0xFFF2A9C7:loc_FFF2A9C7
loc_FFF2A9AC:
  ; XREF IN: 0xFFF2A9A6(Code_Near_Jump)
  FFF2A9AC  755164            cmp     #64h, r1 ; 'd'
  FFF2A9AF  2818              bge.b   loc_FFF2A9C7  ; XREF OUT: 0xFFF2A9C7:loc_FFF2A9C7
  FFF2A9B1  5B77              movu.b  r7, r7
  FFF2A9B3  6107              cmp     #0, r7
  FFF2A9B5  210D              bne.b   loc_FFF2A9C2  ; XREF OUT: 0xFFF2A9C2:loc_FFF2A9C2
  FFF2A9B7  3958FF            bsr.w   sub_FFF2A90F  ; XREF OUT: 0xFFF2A90F:sub_FFF2A90F
  FFF2A9BA  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF2A9C0  F054              bset    #4, [r5].b
loc_FFF2A9C2:
  ; XREF IN: 0xFFF2A9B5(Code_Near_Jump)
  FFF2A9C2  6601              mov.l   #0, r1
  FFF2A9C4  3F6702            rtsd    #8, r6-r7
loc_FFF2A9C7:
  ; XREF IN: 0xFFF2A9A2(Code_Near_Jump), 0xFFF2A9AA(Code_Near_Jump), 0xFFF2A9AF(Code_Near_Jump)
  FFF2A9C7  6611              mov.l   #1, r1
  FFF2A9C9  3F6702            rtsd    #8, r6-r7
