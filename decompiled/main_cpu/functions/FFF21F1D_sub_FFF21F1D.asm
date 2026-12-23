; ============================================================================
; Function: sub_FFF21F1D
; Address:  0xFFF21F1D - 0xFFF21F5D (size=64 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF22226 (sub_FFF22226) [Code_Near_Call]
;   -> 0xFFF2A9CC (sub_FFF2A9CC) [Code_Near_Call]
; ============================================================================

sub_FFF21F1D:
  ; XREF IN: 0xFFF21E8B(Data_Offset), 0xFFF21E9D(Data_Offset), 0xFFF21EAF(Data_Offset), 0xFFF21EC6(Data_Offset)
  FFF21F1D  7EA6              push.l  r6
  FFF21F1F  0515CA01          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF21F23  05EFCA01          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF21F27  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF21F2D  6626              mov.l   #2, r6
  FFF21F2F  F5564A            btst    #6, 4Ah[r5].b
  FFF21F32  211A              bne.b   loc_FFF21F4C  ; XREF OUT: 0xFFF21F4C:loc_FFF21F4C
  FFF21F34  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF21F3A  B145              movu.b  4[r4], r5
  FFF21F3C  64F5              and     #0Fh, r5
  FFF21F3E  6185              cmp     #8, r5
  FFF21F40  210C              bne.b   loc_FFF21F4C  ; XREF OUT: 0xFFF21F4C:loc_FFF21F4C
  FFF21F42  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF21F48  F457              btst    #7, [r5].b
  FFF21F4A  210E              bne.b   loc_FFF21F58  ; XREF OUT: 0xFFF21F58:loc_FFF21F58
loc_FFF21F4C:
  ; XREF IN: 0xFFF21F32(Code_Near_Jump), 0xFFF21F40(Code_Near_Jump)
  FFF21F4C  39DA02            bsr.w   sub_FFF22226  ; XREF OUT: 0xFFF22226:sub_FFF22226
  FFF21F4F  057D8A00          bsr.a   sub_FFF2A9CC  ; XREF OUT: 0xFFF2A9CC:sub_FFF2A9CC
  FFF21F53  6101              cmp     #0, r1
  FFF21F55  1B                bne.s   loc_FFF21F58  ; XREF OUT: 0xFFF21F58:loc_FFF21F58
  FFF21F56  6636              mov.l   #3, r6
loc_FFF21F58:
  ; XREF IN: 0xFFF21F4A(Code_Near_Jump), 0xFFF21F55(Code_Near_Jump)
  FFF21F58  EF61              mov.l   r6, r1
  FFF21F5A  3F6601            rtsd    #4, r6-r6
