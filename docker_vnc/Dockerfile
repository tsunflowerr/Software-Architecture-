FROM archlinux:latest

RUN pacman -Syu --noconfirm && \
    pacman -S --noconfirm openssh tigervnc xorg-xinit xfce4 xfce4-goodies sudo && \
    pacman -Scc --noconfirm

RUN useradd -m -s /bin/bash user && \
    echo "user:user" | chpasswd && \
    echo "user ALL=(ALL) NOPASSWD: ALL" >> /etc/sudoers

RUN mkdir -p /home/user/.vnc && \
    echo "123456" | vncpasswd -f > /home/user/.vnc/passwd && \
    chown -R user:user /home/user/.vnc && \
    chmod 600 /home/user/.vnc/passwd

COPY scripts/xstartup /home/user/.vnc/xstartup
RUN chown user:user /home/user/.vnc/xstartup && chmod +x /home/user/.vnc/xstartup
RUN ssh-keygen -A

COPY start.sh /start.sh
RUN chmod +x /start.sh

EXPOSE 22 5901

CMD ["/start.sh"]
