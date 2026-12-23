; ============================================================================
; Function: sub_FFF61C7D
; Address:  0xFFF61C7D - 0xFFF61CBE (size=65 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF61CC8 (sub_FFF61CBE) [Code_Near_Call]
;   <- 0xFFF63758 (sub_FFF636E1) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF643E3 (sub_FFF643E3) [Code_Near_Call]
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
; Strings referenced (2):
;   0xFFF9CE11: 'RIFF'
;   0xFFF9CE19: 'WAVEdata'
; ============================================================================

sub_FFF61C7D:
  ; XREF IN: 0xFFF61CC8(Code_Near_Call), 0xFFF63758(Code_Near_Call)
  FFF61C7D  7EA6              push.l  r6
  FFF61C7F  60C0              sub     #0Ch, sp
  FFF61C81  EF02              mov.l   sp, r2
  FFF61C83  66C4              mov.l   #0Ch, r4
  FFF61C85  6603              mov.l   #0, r3
  FFF61C87  395C27            bsr.w   sub_FFF643E3  ; XREF OUT: 0xFFF643E3:sub_FFF643E3
  FFF61C8A  5B11              movu.b  r1, r1
  FFF61C8C  6616              mov.l   #1, r6
  FFF61C8E  6101              cmp     #0, r1
  FFF61C90  2127              bne.b   loc_FFF61CB7  ; XREF OUT: 0xFFF61CB7:loc_FFF61CB7
  FFF61C92  FB2211CEF9FF      mov.l   #aRiff, r2; "RIFF"  ; XREF OUT: 0xFFF9CE11:aRiff
  FFF61C98  EF01              mov.l   sp, r1
  FFF61C9A  6643              mov.l   #4, r3
  FFF61C9C  055F9901          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF61CA0  6101              cmp     #0, r1
  FFF61CA2  13                beq.s   loc_FFF61CA5  ; XREF OUT: 0xFFF61CA5:loc_FFF61CA5
  FFF61CA3  6606              mov.l   #0, r6
loc_FFF61CA5:
  ; XREF IN: 0xFFF61CA2(Code_Near_Jump)
  FFF61CA5  FB2219CEF9FF      mov.l   #aWavedata, r2; "WAVEdata"  ; XREF OUT: 0xFFF9CE19:aWavedata
  FFF61CAB  710108            add     #0Ch+var_4, sp, r1
  FFF61CAE  6643              mov.l   #4, r3
  FFF61CB0  054B9901          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF61CB4  6101              cmp     #0, r1
  FFF61CB6  13                beq.s   loc_FFF61CB9  ; XREF OUT: 0xFFF61CB9:loc_FFF61CB9
loc_FFF61CB7:
  ; XREF IN: 0xFFF61C90(Code_Near_Jump)
  FFF61CB7  6606              mov.l   #0, r6
loc_FFF61CB9:
  ; XREF IN: 0xFFF61CB6(Code_Near_Jump)
  FFF61CB9  EF61              mov.l   r6, r1
  FFF61CBB  3F6604            rtsd    #10h, r6-r6
