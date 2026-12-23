; ============================================================================
; Function: sub_5FA8
; Address:  0x00005FA8 - 0x00006020 (size=120 bytes, chunks=1)
; ============================================================================

sub_5FA8:
  ; XREF IN: 0x00004B4A(Data_Read), 0x00004B74(Data_Read), 0x00004B96(Data_Read), 0x00004BC6(Data_Read)
  00005FA8  0480              orc     #0x80, ccr
  00005FAA  20E2              mov.b   @0xFFFFFFE2:8, r0h  ; XREF OUT: 0xFFFFFFE2
  00005FAC  1288              rotl.b  r0l
  00005FAE  6710              bst     #1, r0h
  00005FB0  7200              bclr    #0, r0h
  00005FB2  30E2              mov.b   r0h, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  00005FB4  7000              bset    #0, r0h
  00005FB6  0000              nop
  00005FB8  30E2              mov.b   r0h, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  00005FBA  1288              rotl.b  r0l
  00005FBC  6710              bst     #1, r0h
  00005FBE  7200              bclr    #0, r0h
  00005FC0  30E2              mov.b   r0h, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  00005FC2  7000              bset    #0, r0h
  00005FC4  0000              nop
  00005FC6  30E2              mov.b   r0h, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  00005FC8  1288              rotl.b  r0l
  00005FCA  6710              bst     #1, r0h
  00005FCC  7200              bclr    #0, r0h
  00005FCE  30E2              mov.b   r0h, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  00005FD0  7000              bset    #0, r0h
  00005FD2  0000              nop
  00005FD4  30E2              mov.b   r0h, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  00005FD6  1288              rotl.b  r0l
  00005FD8  6710              bst     #1, r0h
  00005FDA  7200              bclr    #0, r0h
  00005FDC  30E2              mov.b   r0h, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  00005FDE  7000              bset    #0, r0h
  00005FE0  0000              nop
  00005FE2  30E2              mov.b   r0h, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  00005FE4  1288              rotl.b  r0l
  00005FE6  6710              bst     #1, r0h
  00005FE8  7200              bclr    #0, r0h
  00005FEA  30E2              mov.b   r0h, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  00005FEC  7000              bset    #0, r0h
  00005FEE  0000              nop
  00005FF0  30E2              mov.b   r0h, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  00005FF2  1288              rotl.b  r0l
  00005FF4  6710              bst     #1, r0h
  00005FF6  7200              bclr    #0, r0h
  00005FF8  30E2              mov.b   r0h, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  00005FFA  7000              bset    #0, r0h
  00005FFC  0000              nop
  00005FFE  30E2              mov.b   r0h, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  00006000  1288              rotl.b  r0l
  00006002  6710              bst     #1, r0h
  00006004  7200              bclr    #0, r0h
  00006006  30E2              mov.b   r0h, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  00006008  7000              bset    #0, r0h
  0000600A  0000              nop
  0000600C  30E2              mov.b   r0h, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  0000600E  1288              rotl.b  r0l
  00006010  6710              bst     #1, r0h
  00006012  7200              bclr    #0, r0h
  00006014  30E2              mov.b   r0h, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  00006016  7000              bset    #0, r0h
  00006018  0000              nop
  0000601A  30E2              mov.b   r0h, @0xFFFFFFE2:8  ; XREF OUT: 0xFFFFFFE2
  0000601C  067F              andc    #0x7F, ccr
  0000601E  5470              rts
