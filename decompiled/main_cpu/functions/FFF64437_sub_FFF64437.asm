; ============================================================================
; Function: sub_FFF64437
; Address:  0xFFF64437 - 0xFFF64495 (size=94 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF67BE4 (sub_FFF67B96) [Code_Near_Call]
;   <- 0xFFF6807F (sub_FFF67B96) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF00650 (sub_FFF00650) [Code_Near_Jump]
; ============================================================================

sub_FFF64437:
  ; XREF IN: 0xFFF67BE4(Code_Near_Call), 0xFFF6807F(Code_Near_Call)
  FFF64437  6E68              pushm   r6-r8
  FFF64439  EF38              mov.l   r3, r8
  FFF6443B  FB32AA160100      mov.l   #byte_116AA, r3  ; XREF OUT: 0x000116AA:byte_116AA
  FFF64441  EF15              mov.l   r1, r5
  FFF64443  F83408            mov.b   #8, [r3]
  FFF64446  FB32BE180100      mov.l   #byte_118BE, r3  ; XREF OUT: 0x000118BE:byte_118BE
  FFF6444C  EF26              mov.l   r2, r6
  FFF6444E  F83401            mov.b   #1, [r3]
  FFF64451  FB1254180100      mov.l   #byte_11854, r1  ; XREF OUT: 0x00011854:byte_11854
  FFF64457  EF52              mov.l   r5, r2
  FFF64459  FB36FF            mov.l   #-1, r3
  FFF6445C  EF47              mov.l   r4, r7
  FFF6445E  7F87              smovu
  FFF64460  FB427E880000      mov.l   #byte_887E, r4  ; XREF OUT: 0x0000887E:byte_887E
  FFF64466  D346              mov.w   r6, [r4]
  FFF64468  5C85              movu.w  [r8], r5
  FFF6446A  5B77              movu.b  r7, r7
  FFF6446C  715401            add     #1, r5, r4
  FFF6446F  6107              cmp     #0, r7
  FFF64471  14                beq.s   loc_FFF64475  ; XREF OUT: 0xFFF64475:loc_FFF64475
  FFF64472  7154FF            add     #-1, r5, r4
loc_FFF64475:
  ; XREF IN: 0xFFF64471(Code_Near_Jump)
  FFF64475  FB5220190000      mov.l   #byte_1920, r5  ; XREF OUT: 0x00001920:byte_1920
  FFF6447B  E354              mov.l   r4, [r5]
  FFF6447D  FB52E8180000      mov.l   #byte_18E8, r5  ; XREF OUT: 0x000018E8:byte_18E8
  FFF64483  FB4287180100      mov.l   #byte_11887, r4  ; XREF OUT: 0x00011887:byte_11887
  FFF64489  E358              mov.l   r8, [r5]
  FFF6448B  C347              mov.b   r7, [r4]
  FFF6448D  66C1              mov.l   #0Ch, r1
  FFF6448F  6F68              popm    r6-r8
  FFF64491  04BFC1F9          bra.a   sub_FFF00650  ; XREF OUT: 0xFFF00650:sub_FFF00650
