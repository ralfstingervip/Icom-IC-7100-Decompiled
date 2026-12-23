; ============================================================================
; Function: sub_FFF6BB9D
; Address:  0xFFF6BB9D - 0xFFF6BC1D (size=128 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6975E (sub_FFF69424) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF6B945 (sub_FFF6B945) [Code_Near_Call]
;   -> 0xFFF6BC85 (sub_FFF6BC85) [Code_Near_Call]
; ============================================================================

sub_FFF6BB9D:
  ; XREF IN: 0xFFF6975E(Code_Near_Call)
  FFF6BB9D  6E68              pushm   r6-r8
  FFF6BB9F  EF38              mov.l   r3, r8
  FFF6BBA1  EF27              mov.l   r2, r7
  FFF6BBA3  EF16              mov.l   r1, r6
  FFF6BBA5  FB1280880000      mov.l   #byte_8880, r1  ; XREF OUT: 0x00008880:byte_8880
  FFF6BBAB  754340            mov.l   #40h, r3 ; '@'
  FFF6BBAE  6602              mov.l   #0, r2
  FFF6BBB0  7F88              sstr.b
  FFF6BBB2  EF62              mov.l   r6, r2
  FFF6BBB4  FB66FF            mov.l   #-1, r6
  FFF6BBB7  FB1280880000      mov.l   #byte_8880, r1  ; XREF OUT: 0x00008880:byte_8880
  FFF6BBBD  EF63              mov.l   r6, r3
  FFF6BBBF  7F87              smovu
  FFF6BBC1  FB1294880000      mov.l   #byte_8894, r1  ; XREF OUT: 0x00008894:byte_8894
  FFF6BBC7  EF72              mov.l   r7, r2
  FFF6BBC9  EF63              mov.l   r6, r3
  FFF6BBCB  7F87              smovu
  FFF6BBCD  FB12A9880000      mov.l   #byte_88A9, r1  ; XREF OUT: 0x000088A9:byte_88A9
  FFF6BBD3  EF82              mov.l   r8, r2
  FFF6BBD5  EF63              mov.l   r6, r3
  FFF6BBD7  7F87              smovu
  FFF6BBD9  FB4210210000      mov.l   #byte_2110, r4  ; XREF OUT: 0x00002110:byte_2110
  FFF6BBDF  EC45              mov.l   [r4], r5
  FFF6BBE1  FB4280880000      mov.l   #byte_8880, r4  ; XREF OUT: 0x00008880:byte_8880
  FFF6BBE7  97CD              mov.w   r5, 3Eh[r4]
  FFF6BBE9  6605              mov.l   #0, r5
  FFF6BBEB  7EA5              push.l  r5
  FFF6BBED  FB4294880000      mov.l   #byte_8894, r4  ; XREF OUT: 0x00008894:byte_8894
  FFF6BBF3  FB3280880000      mov.l   #byte_8880, r3  ; XREF OUT: 0x00008880:byte_8880
  FFF6BBF9  FB12831C0100      mov.l   #byte_11C83, r1  ; XREF OUT: 0x00011C83:byte_11C83
  FFF6BBFF  754232            mov.l   #32h, r2 ; '2'
  FFF6BC02  3943FD            bsr.w   sub_FFF6B945  ; XREF OUT: 0xFFF6B945:sub_FFF6B945
  FFF6BC05  6240              add     #4, sp
  FFF6BC07  397E00            bsr.w   sub_FFF6BC85  ; XREF OUT: 0xFFF6BC85:sub_FFF6BC85
  FFF6BC0A  FB4284220000      mov.l   #byte_2284, r4  ; XREF OUT: 0x00002284:byte_2284
  FFF6BC10  B8C5              movu.w  4[r4], r5
  FFF6BC12  FB42D81A0000      mov.l   #byte_1AD8, r4  ; XREF OUT: 0x00001AD8:byte_1AD8
  FFF6BC18  92CD              mov.w   r5, 16h[r4]
  FFF6BC1A  3F6803            rtsd    #0Ch, r6-r8
