; ============================================================================
; Function: sub_FFF5FD0A
; Address:  0xFFF5FD0A - 0xFFF5FD3D (size=51 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF5FD3D (sub_FFF5FD3D) [Code_Near_Call]
; ============================================================================

sub_FFF5FD0A:
  ; XREF IN: 0xFFF876BC(Data_Offset)
  FFF5FD0A  7EA6              push.l  r6
  FFF5FD0C  A906              mov.l   arg_8[sp], r6
  FFF5FD0E  FB2290EFF9FF      mov.l   #unk_FFF9EF90, r2  ; XREF OUT: 0xFFF9EF90:unk_FFF9EF90
  FFF5FD14  FB36FF            mov.l   #-1, r3
  FFF5FD17  EF61              mov.l   r6, r1
  FFF5FD19  7F83              scmpu
  FFF5FD1B  201B              beq.b   loc_FFF5FD36  ; XREF OUT: 0xFFF5FD36:loc_FFF5FD36
  FFF5FD1D  FB2292EFF9FF      mov.l   #unk_FFF9EF92, r2  ; XREF OUT: 0xFFF9EF92:unk_FFF9EF92
  FFF5FD23  FB36FF            mov.l   #-1, r3
  FFF5FD26  EF61              mov.l   r6, r1
  FFF5FD28  7F83              scmpu
  FFF5FD2A  200C              beq.b   loc_FFF5FD36  ; XREF OUT: 0xFFF5FD36:loc_FFF5FD36
  FFF5FD2C  A90A              mov.l   arg_C[sp], r2
  FFF5FD2E  EF61              mov.l   r6, r1
  FFF5FD30  390D00            bsr.w   sub_FFF5FD3D  ; XREF OUT: 0xFFF5FD3D:sub_FFF5FD3D
  FFF5FD33  3F6601            rtsd    #4, r6-r6
loc_FFF5FD36:
  ; XREF IN: 0xFFF5FD1B(Code_Near_Jump), 0xFFF5FD2A(Code_Near_Jump)
  FFF5FD36  FB1A7CB9          mov.l   #-4684h, r1
  FFF5FD3A  3F6601            rtsd    #4, r6-r6
